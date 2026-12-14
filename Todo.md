# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
|---|---|
| Étudiant 1 : nom, prénom |NOMENA FITIA Famonjena|
| Étudiant 1 : numéro étudiant | ETU004964|
| Étudiant 1 : user Git |NomenaFitia |
| Étudiant 2 : nom, prénom |RADIMBIARIMANANA Toky |
| Étudiant 2 : numéro étudiant |ETU004964 |
| Étudiant 2 : user Git |touky-maker |
| SGBD choisi (MySQL ou PostgreSQL) |Mysql |
| Lien du dépôt Git |https://github.com/fitiafamonjena/prepa-20261214.git |
| Date de dernière mise à jour | 2026-12-14|

## Avancement global

| Partie | Progression (cases cochées / total) |
|---|---|
| 0. Préparation | 6/ 6 |
| 1. Conception de la base | 8/ 8 |
| 2. Jeu de données de test | 6/ 6 |
| 3. Saisie des tournées | 5/ 5 |
| 4. Requêtes : bénéfices et rentabilité |6 / 6 |
| 5. Pannes et disponibilité | 5/ 5 |
| 6. Salaire des livreurs | 5/ 7 |
| 7. Application web (Flight MVC) | 5/ 7 |
| 8. Finalisation | / 5 |

---

## 0. Préparation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée |toky | À faire | |
| [x] | Structure MVC en place (`controllers`, `models`, `views`, `config`) |fitia | À faire | |
| [x] | Connexion à la base configurée et testée | toky| À faire | |
| [x] | Répartition des tâches entre les deux membres du binôme | fitia| À faire | |
| [x] | Lecture complète du sujet et liste des questions au besoin |fitia | À faire | |

## 1. Conception de la base de données

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) |toky | À faire | |
| [x] | Modèle conceptuel de données (MCD) dessiné | fitia| À faire | |
| [x] | Modèle logique de données (MLD) rédigé |fitia| À faire | |
| [x] | Tables de référence : motos, livreurs, dépôts, zones de livraison |fitia | À faire | |
| [x] | Distance en km définie par couple (dépôt de départ, zone de livraison) |toky | À faire | |
| [x] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone |fitia| À faire | |
| [x] | Table des pannes de moto (date de début, date de fin) |fitia| À faire | |
| [ x] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) |fitia | À faire | |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Script `insert_data.sql` créé | toky| À faire | on prepare le requete et le garder dans la variable $sst|
| [x] | Au moins 4 motos et 4 livreurs |fitia| À faire | |
| [x] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances |fitia | À faire | |
| [ x] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour |toky| À faire | |
| [x] | Cas particuliers présents : un livreur sur deux motos à deux jours différents |fitia| À faire | |
| [x] | Pannes insérées, dont une qui chevauche deux mois | | À faire | |

## 3. Saisie des tournées

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Formulaire de saisie : date et heure de début |fitia | À faire | |
| [x] | Formulaire de saisie : date et heure de fin |fitia| À faire | |
| [x] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) |toky | À faire | |
| [x] | Formulaire de saisie : montant du carburant |toky| À faire | |
| [x ] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début |famonjena| À faire | |

## 4. Requêtes : bénéfices et rentabilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | 1. Liste par jour des motos et du livreur correspondant |fitia | À faire | |
| [x] | 1.a Colonne « kilomètres effectués » |toky| À faire | |
| [x] | 1.b Colonne « montant recette » |fitia| À faire | |
| [x] | 1.c Colonne « montant carburant » | | À faire | |
| [x] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant |fitia| À faire | |
| [x] | 3. Total du montant bénéfice par jour | fitia| À faire | |
| [x] | 4. Tournées les plus rentables par jour |fitia| À faire | |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x ] | Saisie d'une période de panne pour une moto |fitia | À faire | |
| [ x] | 1. Motos disponibles à une date donnée (non en panne à cette date) |fitia | À faire | |
| [x ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) |fitia | À faire | |
| [x ] | Cas testé : panne à cheval sur deux mois | toky| À faire | |
| [x ] | Résultats vérifiés à la main sur un exemple |toky | À faire | |

## 6. Salaire des livreurs

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x ] | Saisie du versement minimum par moto |toky | À faire | |
| [ x] | Versement du jour = total des recettes de la moto pour la journée | toky| À faire | |
| [x ] | Règle : 25 % du versement si versement ≥ minimum | fitia| À faire | |
| [x ] | Règle : 8 % du versement si versement < minimum |fitia | À faire | |
| [x ] | Pourcentages (25 % et 8 %) modifiables depuis l'application | fitia| À faire | |
| [ ] | Affichage du salaire journalier de chaque livreur | | À faire | |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | | À faire | |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x ] | Routes définies et documentées |toky | À faire | |
| [ x] | Page liste journalière motos / livreurs (requête 1) |toky | À faire | |
| [ x] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) | fitia| À faire | |
| [x ] | Page des tournées les plus rentables par jour (requête 4) |fitia | À faire | |
| [ x] | Pages pannes : saisie, motos disponibles, taux de pannes | fitia| À faire | |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages | | À faire | |
| [ ] | Navigation entre les pages (menu) | | À faire | |

## 8. Finalisation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ x] | Application testée de bout en bout avec le jeu de données | fitia| À faire | |
| [ x] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` |fitia | À faire | |
| [ x] | `README.md` : installation, identifiants de test, répartition du travail | | À faire | |
| [ ] | Dernier commit poussé avant l'heure limite | | À faire | |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes | | À faire | |

---

## Journal de bord 

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
| | | | |
| | | | |
| | | | |


