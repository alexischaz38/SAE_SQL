commit;

CREATE TABLE Client_(
   Email VARCHAR2(255) ,
   Nom VARCHAR2(255)  NOT NULL,
   Adresse VARCHAR2(255) ,
   CodePostal NUMBER(10),
   Ville VARCHAR2(255) ,
   NumTel VARCHAR2(255),
   PRIMARY KEY(Email)
);

CREATE TABLE Fleur(
   NomFleur VARCHAR2(255) ,
   TarifFleur BINARY_DOUBLE NOT NULL,
   PRIMARY KEY(NomFleur)
);

CREATE TABLE Livraison(
   Codepostal NUMBER(10),
   TarifLivraison BINARY_DOUBLE NOT NULL,
   PRIMARY KEY(Codepostal)
);

CREATE TABLE Grossiste(
   IdGrossiste VARCHAR2(50) ,
   NomGrossiste VARCHAR2(255)  NOT NULL,
   PRIMARY KEY(IdGrossiste)
);

CREATE TABLE Destination(
   ID_destination NUMBER(10),
   nom_Dest VARCHAR2(255)  NOT NULL,
   num_Tel_Dest VARCHAR2(255)  NOT NULL,
   Ville_Dest VARCHAR2(255)  NOT NULL,
   CodePostal_Dest VARCHAR2(255)  NOT NULL,
   adresseDestinataire VARCHAR2(255)  NOT NULL,
   dateLivraisonEffective DATE NOT NULL,
   PRIMARY KEY(ID_destination)
);

CREATE TABLE Commande(
   NumCommande NUMBER(10),
   DateCommande DATE NOT NULL,
   DateRealisation DATE,
   DatePaiement DATE,
   DateLivraisonEffective DATE,
   Email VARCHAR2(255)  NOT NULL,
   PRIMARY KEY(NumCommande),
   FOREIGN KEY(Email) REFERENCES Client_(Email)
);

CREATE TABLE Composition(
   NumCommande NUMBER(10),
   Numéro_bouquet NUMBER(10),
   NbrBouquets NUMBER(10) NOT NULL,
   PRIMARY KEY(NumCommande, Numéro_bouquet),
   FOREIGN KEY(NumCommande) REFERENCES Commande(NumCommande)
);

CREATE TABLE est_composé_de(
   NumCommande NUMBER(10),
   Numéro_bouquet NUMBER(10),
   NomFleur VARCHAR2(255) ,
   NbrFleur NUMBER(10) NOT NULL,
   PRIMARY KEY(NumCommande, Numéro_bouquet, NomFleur),
   FOREIGN KEY(NumCommande, Numéro_bouquet) REFERENCES Composition(NumCommande, Numéro_bouquet),
   FOREIGN KEY(NomFleur) REFERENCES Fleur(NomFleur)
);

CREATE TABLE possède(
   NumCommande NUMBER(10),
   Codepostal NUMBER(10),
   ID_destination NUMBER(10),
   PRIMARY KEY(NumCommande, Codepostal, ID_destination),
   FOREIGN KEY(NumCommande) REFERENCES Commande(NumCommande),
   FOREIGN KEY(Codepostal) REFERENCES Livraison(Codepostal),
   FOREIGN KEY(ID_destination) REFERENCES Destination(ID_destination)
);

CREATE TABLE Achat(
   NomFleur VARCHAR2(255) , 
   IdGrossiste VARCHAR2(50) ,
   QuantiteFleur NUMBER(10) NOT NULL,
   DateAchat DATE NOT NULL,
   PrixAchatUnitaire BINARY_DOUBLE NOT NULL,
   PRIMARY KEY(NomFleur, IdGrossiste, DateAchat),
   FOREIGN KEY(NomFleur) REFERENCES Fleur(NomFleur),
   FOREIGN KEY(IdGrossiste) REFERENCES Grossiste(IdGrossiste)
);





