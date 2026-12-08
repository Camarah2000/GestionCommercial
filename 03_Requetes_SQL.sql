--Requête 1
select *
from Clients;
--Requête 2
select *
from Produits
where prix>100;
-- Requête 3
SELECT TOP 5
    NomProduit,
    Prix
FROM Produits
ORDER BY Prix DESC;
-- Requête 4
SELECT
    Clients.Nom,
    Clients.Prenom,
    Commandes.IdCommande
FROM Clients
INNER JOIN Commandes
    ON Clients.IdClient = Commandes.IdClient
ORDER BY Clients.Nom;
-- Requête 5 : Calculer le chiffre d'affaires total

SELECT
    SUM(
        Quantite * PrixUnitaire * (1 - Remise / 100.0)
    ) AS ChiffreAffaires
FROM DetailsCommandes;
-- Requête 6 : Trouver le client qui a dépensé le plus

SELECT TOP 1 Nom,Prenom,SUM(Paiements.Montant) AS TotalDepense
FROM Clients 
INNER JOIN Commandes 
    ON Clients.IdClient = Commandes.IdClient
INNER JOIN Paiements 
    ON Commandes.IdCommande= Paiements.IdCommande
WHERE Paiements.StatutPaiement = 'Paye'
GROUP BY Clients.IdClient, Clients.Nom, Clients.Prenom
ORDER BY TotalDepense DESC;
-- Requête 7 : Les produits qui n'ont jamais été commandés

SELECT *
FROM Produits 
WHERE NOT EXISTS (
    SELECT 1
    FROM DetailsCommandes 
    WHERE DetailsCommandes.IdProduit = Produits.IdProduit
);
-- Requête 8 : Les 5 produits les plus vendus

SELECT TOP 5
    P.NomProduit,
    SUM(DC.Quantite) AS QuantiteVendue
FROM DetailsCommandes DC
INNER JOIN Produits P
    ON DC.IdProduit = P.IdProduit
GROUP BY P.IdProduit, P.NomProduit
ORDER BY QuantiteVendue DESC;
-- Requête 10 : les clients qui onts passé plus de 3 commande
select Nom,COUNT(idCommande) as nb_commandes
from  Commandes join Clients on Commandes.IdClient=Clients.IdClient
GROUP BY Nom
having COUNT(idCommande)>=3
ORDER BY nb_commandes DESC;
-- Requête 9 : Calculer le chiffre d'affaires par mois

SELECT
    YEAR(C.DateCommande) AS Annee,
    MONTH(C.DateCommande) AS Mois,
    SUM(
        DC.Quantite * DC.PrixUnitaire * (1 - DC.Remise / 100.0)
    ) AS ChiffreAffaires
FROM Commandes C
INNER JOIN DetailsCommandes DC
    ON C.IdCommande = DC.IdCommande
GROUP BY
    YEAR(C.DateCommande),
    MONTH(C.DateCommande)
ORDER BY
    Annee,
    Mois;

