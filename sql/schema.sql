-- schema.sql : comptes des joueurs (PostgreSQL)

CREATE TABLE php_utilisateurs (
    id                 SERIAL PRIMARY KEY,
    email              TEXT NOT NULL UNIQUE,
    mot_de_passe_hache TEXT NOT NULL,
    cree_le            TIMESTAMPTZ NOT NULL,
    derniere_connexion TIMESTAMPTZ,
    token_reset        TEXT, -- mdp oublié
    token_expiration   TIMESTAMP
);

-- connexions ratées
CREATE TABLE php_tentatives (
    id          SERIAL PRIMARY KEY,
    email_hache TEXT NOT NULL,
    ip_hachee   TEXT NOT NULL,
    horodatage  INTEGER NOT NULL
);
