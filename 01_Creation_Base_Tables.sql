-- 1. Table Clients
CREATE TABLE Clients (
    IdClient INT IDENTITY(1,1) PRIMARY KEY,
    Nom NVARCHAR(100) NOT NULL,
    Prenom NVARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Telephone VARCHAR(20),
    DateInscription DATETIME DEFAULT GETDATE()
);
-- 2. Table Categories
CREATE TABLE Categories (
    IdCategorie INT IDENTITY(1,1) PRIMARY KEY,
    NomCategorie NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255)
);
-- 3. Table Employes

CREATE TABLE Employes (
    IdEmploye INT IDENTITY(1,1) PRIMARY KEY,
    Nom NVARCHAR(100) NOT NULL,
    Prenom NVARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Telephone VARCHAR(20),
    Poste NVARCHAR(100) NOT NULL,
    DateEmbauche DATE NOT NULL
);
-- 4. Table Produits
CREATE TABLE Produits (
    IdProduit INT IDENTITY(1,1) PRIMARY KEY,
    NomProduit NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255),
    Prix DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL,
    IdCategorie INT NOT NULL,

    CONSTRAINT FK_Produits_Categories
    FOREIGN KEY (IdCategorie)
    REFERENCES Categories(IdCategorie),

    CONSTRAINT CK_Produits_Prix
    CHECK (Prix >= 0),

    CONSTRAINT CK_Produits_Stock
    CHECK (Stock >= 0)
);
-- 5. Table Commandes
CREATE TABLE Commandes (
    IdCommande INT IDENTITY(1,1) PRIMARY KEY,
    DateCommande DATETIME DEFAULT GETDATE(),
    Statut NVARCHAR(30) NOT NULL,
    IdClient INT NOT NULL,
    IdEmploye INT NOT NULL,

    CONSTRAINT FK_Commandes_Clients
    FOREIGN KEY (IdClient)
    REFERENCES Clients(IdClient),

    CONSTRAINT FK_Commandes_Employes
    FOREIGN KEY (IdEmploye)
    REFERENCES Employes(IdEmploye)
);
-- 6. Table DetailsCommandes
CREATE TABLE DetailsCommandes (
    IdDetail INT IDENTITY(1,1) PRIMARY KEY,
    IdCommande INT NOT NULL,
    IdProduit INT NOT NULL,
    Quantite INT NOT NULL,
    PrixUnitaire DECIMAL(10,2) NOT NULL,
    Remise DECIMAL(5,2) DEFAULT 0,

    CONSTRAINT FK_Details_Commandes
    FOREIGN KEY (IdCommande)
    REFERENCES Commandes(IdCommande),

    CONSTRAINT FK_Details_Produits
    FOREIGN KEY (IdProduit)
    REFERENCES Produits(IdProduit),

    CONSTRAINT CK_Details_Quantite
    CHECK (Quantite > 0),

    CONSTRAINT CK_Details_Prix
    CHECK (PrixUnitaire >= 0),

    CONSTRAINT CK_Details_Remise
    CHECK (Remise >= 0 AND Remise <= 100)
);

-- 7. Table Paiements
CREATE TABLE Paiements (
    IdPaiement INT IDENTITY(1,1) PRIMARY KEY,
    IdCommande INT NOT NULL,
    DatePaiement DATETIME DEFAULT GETDATE(),
    Montant DECIMAL(10,2) NOT NULL,
    ModePaiement NVARCHAR(50) NOT NULL,
    StatutPaiement NVARCHAR(30) NOT NULL,

    CONSTRAINT FK_Paiements_Commandes
    FOREIGN KEY (IdCommande)
    REFERENCES Commandes(IdCommande),

    CONSTRAINT CK_Paiements_Montant
    CHECK (Montant >= 0)
);
