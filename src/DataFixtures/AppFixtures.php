<?php

namespace App\DataFixtures;

use App\Entity\Pays;
use App\Entity\Piece;
use App\Entity\Version;
use App\Entity\Collectionneur;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;
use Symfony\Component\PasswordHasher\Hasher\UserPasswordHasherInterface;

class AppFixtures extends Fixture
{
    public function __construct(private UserPasswordHasherInterface $passwordHasher) {}

    public function load(ObjectManager $manager): void
    {
        // ===== PAYS =====
        $paysData = [
            ['France', 'FR', 'Actif', true, 1999],
            ['Allemagne', 'DE', 'Actif', true, 1999],
            ['Italie', 'IT', 'Actif', true, 1999],
            ['Espagne', 'ES', 'Actif', true, 1999],
            ['Portugal', 'PT', 'Actif', true, 1999],
            ['Grèce', 'GR', 'Actif', true, 2001],
            ['Belgique', 'BE', 'Actif', true, 1999],
            ['Pays-Bas', 'NL', 'Actif', true, 1999],
        ];

        $pays = [];
        foreach ($paysData as [$nom, $iso, $etat, $emetteur, $euro]) {
            $p = new Pays();
            $p->setPaysNom($nom);
            $p->setPaysIso($iso);
            $p->setPaysEtat($etat);
            $p->setPaysEmmetteur($emetteur);
            $p->setPaysAdoptEuro($euro);
            $manager->persist($p);
            $pays[] = $p;
        }

        // ===== COLLECTIONNEURS =====
        $collectionneurs = [];
        $collectData = [
            ['Ahmed', 'Martin', 'ahmed@coincollect.fr', 'password123'],
            ['Sophie', 'Dupont', 'sophie@coincollect.fr', 'password123'],
            ['Lucas', 'Bernard', 'lucas@coincollect.fr', 'password123'],
        ];

        foreach ($collectData as [$prenom, $nom, $email, $pwd]) {
            $c = new Collectionneur();
            $c->setPrenom($prenom);
            $c->setNom($nom);
            $c->setEmail($email);
            $c->setPassword($this->passwordHasher->hashPassword($c, $pwd));
            $manager->persist($c);
            $collectionneurs[] = $c;
        }

        // ===== PIÈCES + VERSIONS =====
        $piecesData = [
            [
                'piece' => ['Euro 2€ Marianne', 2.00],
                'version' => ['Courante', 'Représentation de Marianne', 8.50, 25, 'Bimétallique', 'Striée', false, 0],
                'collectionneur' => 0,
            ],
            [
                'piece' => ['Napoléon Or 20F', 20.00],
                'version' => ['Historique', 'Pièce en or de l\'époque napoléonienne', 6.45, 21, 'Or', 'Lisse', true, 1],
                'collectionneur' => 0,
            ],
            [
                'piece' => ['Euro 1€ Allemagne', 1.00],
                'version' => ['Courante', 'Aigle fédéral allemand', 7.50, 23, 'Bimétallique', 'Striée', false, 1],
                'collectionneur' => 1,
            ],
            [
                'piece' => ['Euro 2€ Colisée', 2.00],
                'version' => ['Commémorative', 'Le Colisée de Rome', 8.50, 25, 'Bimétallique', 'Inscrite', true, 2],
                'collectionneur' => 1,
            ],
            [
                'piece' => ['Euro 50cts Espagne', 0.50],
                'version' => ['Courante', 'Portrait de Miguel de Cervantes', 7.80, 24, 'Nordique Or', 'Striée', false, 3],
                'collectionneur' => 2,
            ],
            [
                'piece' => ['Euro 2€ Athènes', 2.00],
                'version' => ['Commémorative', 'Jeux Olympiques d\'Athènes 2004', 8.50, 25, 'Bimétallique', 'Inscrite', true, 5],
                'collectionneur' => 2,
            ],
        ];

        foreach ($piecesData as $data) {
            // Créer la pièce
            $piece = new Piece();
            $piece->setPieceLib($data['piece'][0]);
            $piece->setPieceValMon($data['piece'][1]);
            $piece->setCreatedBy($collectionneurs[$data['collectionneur']]);
            $manager->persist($piece);

            // Créer la version
            $version = new Version();
            $version->setPieceId($piece);
            $version->setVersType($data['version'][0]);
            $version->setVersDescrip($data['version'][1]);
            $version->setVersMassPc($data['version'][2]);
            $version->setVersDiamPc($data['version'][3]);
            $version->setVersMetPc($data['version'][4]);
            $version->setVersTrancPc($data['version'][5]);
            $version->setVersEdLim($data['version'][6]);
            $version->setPaysId($pays[$data['version'][7]]);
            $manager->persist($version);
        }

        $manager->flush();
    }
}