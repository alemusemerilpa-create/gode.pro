-- Struttura del database di gode.pro (MySQL 8 / MariaDB 10.5+)
SET NAMES utf8mb4;

-- Utenti: chi carica i giochi (sviluppatori), chi li compra, chi li esamina
CREATE TABLE IF NOT EXISTS utenti (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email         VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,              -- password_hash() di PHP, mai la password in chiaro
  nome_pubblico VARCHAR(80)  NOT NULL,
  ruolo         ENUM('utente','revisore','admin') NOT NULL DEFAULT 'utente',
  creato_il     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Giochi caricati
CREATE TABLE IF NOT EXISTS giochi (
  id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  autore_id        INT UNSIGNED NOT NULL,
  titolo           VARCHAR(120) NOT NULL,
  slug             VARCHAR(140) NOT NULL UNIQUE,     -- per l'indirizzo: gode.pro/giochi/slug
  descrizione      TEXT,
  genere           VARCHAR(40),
  piattaforma      VARCHAR(40),                      -- web, windows, android...
  prezzo_suggerito_cent INT UNSIGNED,                -- calcolato dall'algoritmo
  prezzo_cent      INT UNSIGNED NOT NULL DEFAULT 0,  -- prezzo scelto dall'autore (0 = gratis)
  stato            ENUM('bozza','in_attesa','in_revisione','da_completare','pubblicato','rifiutato') NOT NULL DEFAULT 'bozza',
  caricato_il      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revisione_dal    DATETIME,                         -- caricato_il + 24 ore: da quando un revisore può esaminarlo
  pubblicato_il    DATETIME,
  FOREIGN KEY (autore_id) REFERENCES utenti(id),
  INDEX (stato), INDEX (autore_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- File e versioni di ogni gioco (il file vero sta sul server, qui solo il percorso)
CREATE TABLE IF NOT EXISTS versioni (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gioco_id    INT UNSIGNED NOT NULL,
  numero      VARCHAR(20) NOT NULL,                 -- es. 1.0.2
  percorso    VARCHAR(255) NOT NULL,                -- es. uploads/giochi/42/v1.0.2.zip
  dimensione  BIGINT UNSIGNED,
  sha256      CHAR(64),                             -- per controllare che il file non sia cambiato
  creato_il   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (gioco_id) REFERENCES giochi(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Immagini e video di presentazione
CREATE TABLE IF NOT EXISTS media (
  id        INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gioco_id  INT UNSIGNED NOT NULL,
  tipo      ENUM('copertina','screenshot','video') NOT NULL,
  percorso  VARCHAR(255) NOT NULL,
  ordine    SMALLINT NOT NULL DEFAULT 0,
  FOREIGN KEY (gioco_id) REFERENCES giochi(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Esame umano dopo 24 ore
CREATE TABLE IF NOT EXISTS revisioni (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gioco_id     INT UNSIGNED NOT NULL,
  revisore_id  INT UNSIGNED NOT NULL,
  esito        ENUM('approvato','da_completare','rifiutato') NOT NULL,
  note         TEXT,
  creata_il    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (gioco_id) REFERENCES giochi(id) ON DELETE CASCADE,
  FOREIGN KEY (revisore_id) REFERENCES utenti(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Acquisti (il pagamento vero lo gestisce il servizio di pagamento: qui solo il riferimento)
CREATE TABLE IF NOT EXISTS acquisti (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gioco_id       INT UNSIGNED NOT NULL,
  acquirente_id  INT UNSIGNED NOT NULL,
  importo_cent   INT UNSIGNED NOT NULL,
  stato          ENUM('in_attesa','pagato','rimborsato') NOT NULL DEFAULT 'in_attesa',
  rif_pagamento  VARCHAR(120),                       -- id della transazione del servizio di pagamento
  creato_il      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY (gioco_id, acquirente_id),
  FOREIGN KEY (gioco_id) REFERENCES giochi(id),
  FOREIGN KEY (acquirente_id) REFERENCES utenti(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Recensioni dei giocatori
CREATE TABLE IF NOT EXISTS recensioni (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  gioco_id   INT UNSIGNED NOT NULL,
  utente_id  INT UNSIGNED NOT NULL,
  voto       TINYINT UNSIGNED NOT NULL CHECK (voto BETWEEN 1 AND 5),
  testo      TEXT,
  creata_il  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY (gioco_id, utente_id),
  FOREIGN KEY (gioco_id) REFERENCES giochi(id) ON DELETE CASCADE,
  FOREIGN KEY (utente_id) REFERENCES utenti(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
