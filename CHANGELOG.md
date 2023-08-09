# Changelog

Application de gestion des matériels de la plateforme E2PN


## [E2PN - V1.0.6] - 2023-06-05

### Added

- Fonction d’édition d'un commentaire sur la page "Validation des commentaires"

### Changed

- Ajout de l’événement 'keypress' sur le bouton 'Enter' pour la recherche d'un matériel
- Redirection après l'édition d'un commentaire vers la page du matériel commentée
- Suppression du bouton 'Sauvegarder et Valider' de la page 'Commentaire'
- Refactoring de la page d'accueil : suppression de la puce contenant le lien la liste de tous les matériels


## [E2PN - V1.0.5] - 2023-05-10

### Added

- Validation d'un commentaire édité

### Fixed

- Édition d'un commentaire


## [E2PN - V1.0.4] - 2023-05-02

### Added

- Édition d'un commentaire depuis leur historique sur la page "Détails d'un matériel".
- Recherche des matériels avec une référence non-exacte.

### Fixed

- Page de déplacements de matériels

## [E2PN - V1.0.3] - 2023-04-12

### Fixed

- Pages "User" et "Comment" depuis l'onglet "Details des pages"


## [E2PN - V1.0.2] - 2023-03-28

### Fixed

- Mouvement de matériels.
- Ajout de commentaires via l'onglet "Détails d'un Materiel".
- Affichage de l'historique des commentaires.

### Changed

- Passage de Flask-Security à Flask-Security-Too.
- Passage à l'identification via le username et non plus à l'email.
- Nettoyage des vues create et edit pour un User.


## [E2PN - V0.9] - 2023-02-23

### Added

- Suppression d'un commentaire depuis la page de validation
- Installation de l'outil 'pre-commit' pour la qualité du code

### Changed

- Réécriture en français de l'interface

### Fixed

- Historique des commentaires depuis la page "Details d'un Material"


## [E2PN - V0.7] - 2022-12-01

### Added

- Ajout de l'attribut last_login pour un user

### Changed

- Gestion et réécriture en français de la page d'accueil
- Catégorisation des tables dans la barre de menu

## [E2PN - V0.6] - 2022-11-18

Déplacement de l'application vers e2pn.ijclab.in2p3.fr

### Added

- Workflow 'Matériel', depuis le flash d'un QRCode jusqu’à l'ouverture de la page du Material flashé.
- Ajout de la page d'accueil avec :

  - Un champ de recherche du Material par référence (#74).
  - Un lien vers la page Material affichant soit tous si on est admin soit que les Material fonctionnel ou inconnu pour les enseignants.

## [E2PN - V0.5] - 2022-10-21

### Added

- Ajout des QR Codes et de la vue TypeView au lieu de table Type
