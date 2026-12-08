Ce dossier contient les fichiers nécessaires à la création et à l'initialisation de la base de données PostgreSQL du projet SAE-HOPITAL.

Fichiers

schema.sql : création de la structure de la base de données (tables, clés primaires, clés étrangères, contraintes et index).

seed.sql : insertion des données de test nécessaires au développement.

Installation

1. Créer une base de données

Créer une nouvelle base de données PostgreSQL, par exemple sae_hopital.

2. Importer la structure

Exécuter le fichier schema.sql sur la base de données nouvellement créée.

3. Insérer les données de test

Exécuter ensuite le fichier seed.sql.

Important : le fichier seed.sql utilise des instructions COPY FROM stdin. Il est donc recommandé de l'importer avec psql plutôt que de le coller directement dans le Query Tool de pgAdmin.

Informations

Les comptes utilisateurs ne sont pas initialisés dans le seed. Leur création et leur gestion seront assurées par le backend.