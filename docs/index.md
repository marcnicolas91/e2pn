# Documentation associée au projet E2PN

La Plateforme Enseignements Expérimentaux en Physique Nucléaire (E2PN) est une plateforme dédiée à la maintenance, au développement et à la coordination du matériel utilisé pour les enseignements expérimentaux en physique nucléaire des Masters de l’UFR des Sciences de l’Université Paris-Saclay (General Physics, Physique Appliquée, Physique Fondamentale, Nuclear Energy, ENS et M2 NPAC)

## Outil utilisé pour la documentation

Le projet utilise l'environnement [mkdocstrings](https://github.com/mkdocstrings), et plus précisemment les outils suivants :

* [MkDocs](https://www.mkdocs.org/) pour la génération du site statique
* [mkdocstrings](http://mkdocstrings.github.io/) pour générer la documentation de développement
* le style [Material for MkDocs](https://github.com/squidfunk/mkdocs-material)

## Organisation technique de la documentation

    mkdocs.yml            # The configuration file.
    docs/
        index.md          # The documentation homepage.
        tutorials.md      # Tutorials
        how-to-guides.md  # How-to
        reference.md      # Development reference

