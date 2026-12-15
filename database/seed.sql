-- Dati iniziali: un account amministratore.
-- Dopo l'importazione cambia subito la password dal sito (questa è solo segnaposto e non funziona per accedere).
INSERT INTO utenti (email, password_hash, nome_pubblico, ruolo)
VALUES ('admin@gode.pro', 'DA_IMPOSTARE', 'Gode', 'admin');
