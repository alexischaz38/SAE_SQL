Insert into client_ values ('juliette@laposte.net', 'Juliette', '7 rue du général Leclerc', '69100', 'Villeurbanne', '0607890123');

Insert into fleur values ('rose',2.0);
Insert into fleur values ('tulipe',1.5);

Insert into Livraison values (69100,6);

Insert into Destination values (1234,'Jean','0789012345','Villeurbanne',69100,'60 grande rue', '05/10/2025');

Insert into commande (NumCommande,DateCommande,DatePaiement,DateLivraisonEffective,Email) 
values (1234,'01/10/2025','01/10/2025','05/10/2025','juliette@laposte.net');

Insert into Composition values (1234,1,2);

Insert into est_composé_de values (1234,1,'rose',10);
Insert into est_composé_de values (1234,1,'tulipe',6);

select * from client_;
select * from commande;
select * from fleur;
select * from Livraison;
select * from Destination;
select * from Composition;
select * from est_composé_de;

//il reste a remplir "possède" et "achat"

