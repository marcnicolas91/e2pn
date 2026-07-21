<div align="center">
  <img src="app/assets/image/e2pn_logo.png" alt="E2PN Logo" height="100"/>
</div>

<br/>

<div align="center">
![Version](https://img.shields.io/badge/version-1.1-orange.svg) 
![Licence](https://img.shields.io/badge/license-GNU-yellow.svg) 
![Last Update](https://img.shields.io/badge/%F0%9F%93%85%20Last%20update%20-%20July%2026%2C%202023-green.svg)
</div>

<br/>

*E2PN Materials* est une application Web Flask utilisée par les enseignants
des Masters de physique nucléaire de l'Université Paris-Saclay pour gérer
le matériel prêté aux étudiants (inventaire, emprunts, réservations de
salles). Les données sont stockées dans PostgreSQL, le schéma est géré par
Alembic (Flask-Migrate), et l'appli tourne dans Docker.

## Prérequis

- Python 3.10+
- Docker et Docker Compose (pour la base PostgreSQL, ou pour l'appli entière)

## Installation

```bash
git clone <url-du-repo>
cd e2pn

python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

cp .env.example .env
# éditer .env et ajouter :
# DATABASE_URL=postgresql://e2pn_user:admin@localhost:5433/e2pn

docker compose up -d db

flask db upgrade

flask run
```

L'application est alors disponible sur http://127.0.0.1:5000.

### Charger des données de démo (optionnel)

```bash
docker exec -i e2pn-db psql -U e2pn_user -d e2pn < db/seed_feed.sql
```

Si la commande ci-dessus (ou `make seed`) ne fonctionne pas chez vous,
vous pouvez charger les données manuellement :

1. Ouvrez le fichier `db/seed_feed.sql` dans un éditeur de texte et copiez
   tout son contenu.
2. Ouvrez pgAdmin (ou votre moteur de base de données préféré) et
   connectez-vous à la base `e2pn` (voir les identifiants dans
   `docker-compose.yml` : utilisateur `e2pn_user`, base `e2pn`, port `5433`).
3. Ouvrez un outil de requête (« Query Tool » dans pgAdmin) sur cette base.
4. Collez le contenu du fichier et exécutez la requête (F5 dans pgAdmin).

### Créer un compte administrateur

```bash
python create_admin.py
```

(`create_user.py` permet de créer un utilisateur simple de la même façon.)

## Tout lancer via Docker

Pour lancer la base **et** l'application dans des conteneurs (sans
environnement Python local) :

```bash
docker compose up -d
```

Le service `web` exécute automatiquement `flask db upgrade` au démarrage
(voir `Dockerfile`).

## Tests

```bash
pytest
```

## Documentation en ligne

L'ensemble de la documentation est générée lors de l'intégration continue et est disponible sur [Pages](https://web-ijclab.pages.in2p3.fr/e2pn/).


## License

<div align="center" style="justify-content: space-evenly;">
  <div class="item">
    Copyright © 2023 [IJCLab](https://ijclab.in2p3.fr/). - 
    This project is [GNU AGPLv3](https://gitlab.in2p3.fr/Web-IJCLab/e2pn/-/blob/develop/LICENSE) licensed.
  </div>
</div>
