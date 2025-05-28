CREATE TABLE utilisateur (
    id UUID PRIMARY KEY,
    prenom VARCHAR(100),
    nom VARCHAR(100),
    email VARCHAR(255) UNIQUE NOT NULL,
    motDePasse VARCHAR(255) NOT NULL,
    dateNaissance TIMESTAMP,
    adressePostale TEXT,
    langue VARCHAR(50) CHECK (langue IN ('Anglais', 'Français', 'Allemand', 'Espagnol')),
    pays VARCHAR(50) CHECK (pays IN ('Royaume-Uni', 'France', 'Allemagne', 'Espagne', 'Russie', 'Turquie', 'Italie', 'Ukraine', 'Pologne'))
);

CREATE TABLE agence (
    id UUID PRIMARY KEY,
    nom VARCHAR(100),
    ville VARCHAR(100),
    pays VARCHAR(100),
    adresse TEXT
);

CREATE TABLE vehicule (
    id UUID PRIMARY KEY,
    categorieACRISS VARCHAR(10),
    modele VARCHAR(100),
    marque VARCHAR(100)
);

CREATE TABLE offre (
    id UUID PRIMARY KEY,
    vehicule_id UUID REFERENCES Vehicule(id),
    agence_id UUID REFERENCES Agence(id),
    dateDebut TIMESTAMP,
    dateFin TIMESTAMP,
    villeDepart VARCHAR(100),
    villeRetour VARCHAR(100),
    tarif DECIMAL(10, 2)
);

CREATE TABLE reservation (
    id UUID PRIMARY KEY,
    utilisateur_id UUID REFERENCES Utilisateur(id) ON DELETE CASCADE,
    offre_id UUID REFERENCES Offre(id) ON DELETE CASCADE,
    statut VARCHAR(50) CHECK (statut IN ('en_attente', 'confirmée', 'annulée')),
    dateCreation TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE messageSupport (
    id UUID PRIMARY KEY,
    utilisateur_id UUID REFERENCES Utilisateur(id) ON DELETE CASCADE,
    contenu TEXT,
    statut VARCHAR(50) CHECK (statut IN ('en_attente', 'en_cours', 'répondu')),
    type VARCHAR(50) CHECK (type IN ('utilisateur', 'support')),
    dateCreation TIMESTAMP
);

CREATE TABLE sessionChat (
    id UUID PRIMARY KEY,
    utilisateur_id UUID REFERENCES Utilisateur(id) ON DELETE CASCADE,
    dateCreation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(50) CHECK (statut IN ('actif', 'clos'))
);

CREATE TABLE messageChat (
    id UUID PRIMARY KEY,
    session_id UUID REFERENCES SessionChat(id) ON DELETE CASCADE,
    auteur VARCHAR(50) CHECK (auteur IN ('utilisateur', 'support')),
    contenu TEXT,
    horodotage TIMESTAMP
);

