/*
                    ==== REGLES DE GESTION ====
    Impossible pour un livreur de changer de moto en pleine tournée
    Une moto doit au moins avoir 25 tournées dans son actif au cours d'un mois
    Chaque moto doit avoir un minimum de recette à aller chercher par jour 
    Une moto ne peut pas être utiliser par deux personnes au cours de deux tournées le même jour
    Un livreur ne peut pas effectuer plus de x livraisons par jour
    

    ===Livreurs===
    id
    nom

    ===Motos===
    id
    nom
    recette_minimum

    ===Depots===
    id
    nom

    ===Zones===
    id
    nom

    ===Distances===
    id          (pk)
    depot       (fk)
    zone        (fk)
    distance   - km

    ===Tournées===
    id          (pk)
    date_debut  
    date_fin 
    livreur     (fk)
    moto        (fk)
    recette   - float
    carburant - float
    depot       (fk)
    zone        (fk)

    ===Panne moto===
    id          (pk)
    moto        (fk)
    date_debut  
    date_fin

    ===Paramètre salaire===
    id            (pk)
    moto          (fk)
    pourcentage - float


*/

