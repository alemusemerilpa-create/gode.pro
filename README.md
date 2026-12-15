# gode.pro

Piattaforma dove gli utenti caricano i propri videogiochi e li mettono in vendita.
Un algoritmo suggerisce il prezzo, dopo 24 ore una persona esamina il gioco e, completati i dati, il gioco diventa acquistabile.

## Struttura

| Cartella | Contenuto |
|---|---|
| `web/` | Il sito www.gode.pro (pagine PHP/HTML, CSS, JavaScript) |
| `database/` | Struttura del database MySQL (`schema.sql`) e dati iniziali (`seed.sql`) |

## Installare il database

1. Crea un database MySQL vuoto dal pannello del tuo hosting (o con phpMyAdmin).
2. Importa `database/schema.sql`, poi `database/seed.sql`.

## Configurare il sito

1. Copia `web/config.example.php` in `web/config.php`.
2. Scrivi in `config.php` i dati del database.
3. `config.php` **non** va caricato su GitHub: contiene la password (è già escluso da `.gitignore`).
