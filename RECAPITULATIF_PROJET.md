# Fonctionnalités et pages réalisées

## Fonctionnalités

- **Comptes** : inscription, connexion, déconnexion, « se souvenir de moi »
- **Profil collectionneur** : affichage des infos (nom, prénom, email) ; modification du profil et du mot de passe
- **Pièces** : liste de toutes les pièces (visible sans être connecté) ; ajout et modification de pièces (utilisateur connecté) ; détail d’une pièce ; suppression ; chaque pièce peut être liée au collectionneur qui l’a créée ; saisie des infos de **version** (pays, métal, dimensions, etc.) avec la pièce
- **Référentiels (CRUD complet)** : collectionneurs (back-office), pays, émissions, versions, liaison version ↔ émission (`versionemiss`), collections (lien collectionneur / version avec quantité)

---

## Pages (routes)

| Page | URL |
|------|-----|
| Accueil | `/` |
| Connexion | `/login` |
| Inscription | `/register` |
| Déconnexion | `/logout` |
| Profil | `/profile` |
| Modifier le profil | `/profile/edit` |
| Galerie / liste des pièces | `/piece` |
| Nouvelle pièce | `/piece/new` |
| Détail d’une pièce | `/piece/{id}` |
| Modifier une pièce | `/piece/{id}/edit` |
| Collectionneurs (CRUD) | `/collectionneur`, `/collectionneur/new`, `/collectionneur/{id}`, etc. |
| Pays (CRUD) | `/pays`, … |
| Émissions (CRUD) | `/emission`, … |
| Versions (CRUD) | `/version`, … |
| Versions / émissions (CRUD) | `/versionemiss`, … |
| Collections (CRUD) | `/collection`, … |


