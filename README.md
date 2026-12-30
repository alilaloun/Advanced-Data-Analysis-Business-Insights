# SQL – Advanced Data Analysis & Business Insights

## Présentation du projet

Ce projet consiste à mettre en pratique des compétences avancées en SQL à travers différentes problématiques liées à l'analyse de données et aux besoins métier.

À partir de plusieurs jeux de données, j'ai travaillé sur des sujets variés tels que l'analyse des ventes, le suivi des commandes, l'étude du comportement des clients, la performance des produits ainsi que l'analyse d'indicateurs socio-économiques.

L'objectif est d'aller au-delà de la simple extraction de données en utilisant SQL pour structurer l'information, construire des indicateurs pertinents et apporter des éléments de réponse à différentes problématiques métier.

## Objectifs

- Exploiter et analyser des données issues de plusieurs tables.
- Répondre à des problématiques métier à l'aide de requêtes SQL.
- Construire des indicateurs pour suivre les ventes et l'activité commerciale.
- Analyser les comportements et les dépenses des clients.
- Comparer les performances des produits et identifier des tendances.
- Utiliser des fonctionnalités avancées de SQL pour réaliser des analyses approfondies.

## Analyses réalisées

### 1. Analyse commerciale et suivi des ventes

- Calcul du chiffre d'affaires mensuel.
- Identification des commandes dont le montant dépasse un seuil défini.
- Calcul des ventes cumulées dans le temps.
- Calcul de moyennes mobiles sur six mois.
- Analyse de la répartition des dépenses des clients.

### 2. Analyse des clients

- Identification des clients ayant réalisé les dépenses les plus importantes.
- Répartition des clients par tranches de dépenses.
- Analyse de l'évolution des volumes commandés.
- Comparaison des commandes successives pour chaque client.

### 3. Analyse des produits et des performances

- Identification des produits présents dans une table mais absents d'une autre.
- Comparaison des prix entre différents produits.
- Classement des produits selon les quantités commandées.
- Identification des produits les plus populaires au sein des commandes.
- Analyse des produits fabriqués par chaque usine.

### 4. Analyse et transformation des données

- Gestion des valeurs manquantes.
- Identification et traitement des doublons.
- Classement des résultats scolaires.
- Analyse d'indicateurs socio-économiques par pays.
- Manipulation des dates et des chaînes de caractères.

## Compétences SQL mobilisées

| Compétences | Applications |
|:---|:---|
| Jointures (INNER JOIN, LEFT JOIN) | Croisement de données entre plusieurs tables |
| CTE | Structuration de requêtes complexes |
| Sous-requêtes | Réalisation d'analyses intermédiaires |
| Fonctions d'agrégation | Calcul de statistiques et d'indicateurs |
| ROW_NUMBER | Numérotation et déduplication |
| DENSE_RANK | Classement des produits et des résultats |
| LAG | Comparaison entre commandes successives |
| NTILE | Répartition des clients en groupes |
| Fonctions de dates | Analyse temporelle |
| COALESCE | Gestion des valeurs NULL |
| Fonctions de fenêtrage | Calculs cumulés et moyennes mobiles |

## Environnement technique

- SQL
- MySQL
- MySQL Workbench

## Organisation du projet

```text
SQL-Advanced-Data-Analysis/
│
├── data/
│   └── database_setup.sql
│
├── queries/
│   └── advanced_sql_queries.sql
│
└── README.md
```

## Exécution du projet

Pour reproduire les analyses :

1. Ouvrir MySQL Workbench et établir une connexion au serveur MySQL.
2. Exécuter le script `database_setup.sql` afin de créer les tables et d'insérer les données.
3. Ouvrir le fichier `advanced_sql_queries.sql`.
4. Exécuter les requêtes pour consulter les résultats et reproduire les différentes analyses.

## Conclusion et perspectives

Ce projet m'a permis de développer une approche plus approfondie de SQL en travaillant sur des problématiques variées liées à l'analyse de données.

Au-delà de la maîtrise des fonctionnalités techniques, ce travail m'a permis de mieux comprendre comment exploiter des données pour construire des indicateurs, analyser une activité et répondre à des questions métier.

Je souhaite poursuivre cette démarche en travaillant sur des jeux de données plus complets, en développant des analyses plus approfondies et en mettant davantage l'accent sur l'interprétation des résultats et leur utilisation dans la prise de décision.
