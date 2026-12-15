<?php

namespace app\controllers;

use Flight;
use PDO;
use flight\Engine;
use app\models\ProduitModel;
use flight\database\SimplePdo;

class Controller {

	protected Engine $app;
	public function __construct($app) {
		$this->app = $app;
	}

    public function getLivreur():array
    {
        $statement = Flight::db()->prepare("select * from livreurs");
        $statement->execute();

        return $statement->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getMoto():array
    {
        $statement = Flight::db()->prepare("select * from motos");
        $statement->execute();

        return $statement->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getDepot():array
    {
        $statement = Flight::db()->prepare("select * from depots");
        $statement->execute();

        return $statement->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getZoneLivraison():array
    {
        $statement = Flight::db()->prepare("select * from zones");
        $statement->execute();

        return $statement->fetchAll(PDO::FETCH_ASSOC);
    }

    public function showForm(string $id): void
    {
        $livreurs = $this->getLivreur();
        $motos = $this->getMoto();
        $depots = $this->getDepot();
        $zones = $this->getZoneLivraison();
        Flight::render('FormTournee', ['livreurs' => $livreurs, 'motos' => $motos, 'depots' => $depots, 'zones' => $zones]);
    }
}