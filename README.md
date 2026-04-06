# 🪙 CoinCollect

> La liste des derniers ajouts se trouve dans le fichier [dernierAjout.md](./dernierAjout.md)

Application web de mise en relation de collectionneurs de pièces de monnaie, développée en groupe avec **Symfony** dans le cadre du cours de **Développement Web** — Licence 3, ULHN.

Inspirée du fonctionnement de **Leboncoin**, la plateforme permet aux collectionneurs d'enregistrer leurs pièces et de les proposer à la **vente** ou à l'**échange**.

---

## 🎯 Objectif

Mettre en relation des collectionneurs autour d'un système simple de gestion, de vente et d'échange de pièces. Un collectionneur peut :

- s'inscrire sur le site
- enregistrer les pièces qu'il possède
- consulter les pièces proposées par d'autres collectionneurs
- proposer une pièce à la vente ou à l'échange

---

## ✅ Fonctionnalités

- Inscription et connexion des collectionneurs
- Gestion du profil collectionneur
- Ajout, modification et suppression de pièces
- Gestion des pays, émissions et versions de pièces
- Consultation de la galerie publique
- Proposition de pièces à la vente ou à l'échange
- Contact du collectionneur depuis la galerie
- Données de démonstration via Fixtures

---

## 🛠️ Technologies

- Symfony 7 / PHP 8.2
- Doctrine ORM / PostgreSQL
- Twig / AssetMapper

---

## ⚙️ Installation
```bash
git clone https://github.com/votre-username/coincollect.git
cd coincollect
composer install
cp .env .env.local  # configurer DATABASE_URL
php bin/console doctrine:database:create
php bin/console doctrine:migrations:migrate
php bin/console doctrine:fixtures:load
symfony server:start
```
---

## 🚀 Améliorations possibles

- 💬 Système de messagerie interne entre collectionneurs
- 🔔 Notifications lors d'une offre d'échange ou de vente
- 🖼️ Upload de photos des pièces
- 🔍 Recherche et filtres avancés dans la galerie (par pays, métal, valeur...)
- ⭐ Système de notation des collectionneurs
- 📱 Version mobile responsive améliorée
- 🗺️ Carte interactive des collectionneurs par pays
- 📈 Tableau de bord avec statistiques personnelles
- 🔒 Authentification via Google / GitHub (OAuth)
- 🌍 Internationalisation du site (EN, ES, DE...)

---

## 🎓 Contexte académique

Projet de groupe — Développement Web — Licence 3 ULHN 2025-2026