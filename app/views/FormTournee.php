<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulaire Tournee</title>
</head>
<body>
    <h1>Formulaire Tournee</h1>
    <form action="\tournee?action=s" method="get">
        <p>Moto <select name="moto">
            <?php if (!empty($motos)) {
                foreach($motos as $moto) {?>
                    <option value="<?= $moto["id"] ?>"><?= $moto["nom"] ?></option>
            <?php } 
            } ?>
        </select></p>
        <p>Livreur <select name="livreur" id="">
            <?php if (!empty($livreurs)) {
                foreach($livreurs as $livreur) {?>
                    <option value="<?= $livreur["id"] ?>"><?= $livreur["nom"] ?></option>
            <?php } 
            } ?>
        </select></p>
        <p>Date <input type="date" name="date_debut"> Heure <input type="number" name="heure_debut" max=24 min=1> (Debut)</p>
        <p>Date <input type="date" name="date_fin"> Heure <input type="number" name="heure_fin" max=24 min=1> (Fin)</p>
        <p>Carburant(L) <input type="number" name="carburant"></p>
        <p>Depot <select name="depot">
            <?php if (!empty($depots)) {
                foreach($depots as $depot) {?>
                    <option value="<?= $depot["id"] ?>"><?= $depot["nom"] ?></option>
            <?php }
            } ?>
        </select></p>
        <p>Zone de livraison <select name="zone_livraison">
            <?php if (!empty($zones)) {
                foreach($zones as $zone) {?>
                    <option value="<?= $zone["id"] ?>"><?= $zone["nom"] ?></option>
            <?php }
            } ?>
        </select></p>
        <input type="submit" value="Ajouter">
    </form>
</body>
</html>