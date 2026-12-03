
# DATA VISUALIZATION – INTÉGRITÉ DES VISUALISATIONS ET TABLEAU DE BORD INTERACTIF

**Projet : ENERGIE FRANCE**  
**Étudiante : Haiga**  
**Formation : Sciences des données – Université Paris Cité**  
**Date : 03 décembre 2026**

---

# PARTIE 1 – INTÉGRITÉ DES VISUALISATIONS

## Introduction

Une visualisation de données doit représenter les informations de manière fidèle et compréhensible. Une mauvaise représentation peut déformer les résultats et conduire à des interprétations incorrectes.

Cette partie présente les règles 17 à 25 du support GoldenViz :

https://goldenviz.org/fr/integrity.html

## Règle 17 – Échelle appropriée

**Problème :** Une échelle mal choisie peut amplifier ou minimiser visuellement les différences entre les valeurs.

**Conséquence :** Le lecteur peut surestimer ou sous-estimer les écarts observés.

**Correction :** Choisir une échelle adaptée aux données. Pour les graphiques en barres, utiliser généralement une base à zéro.

## Règle 18 – Type de graphique

**Problème :** Utiliser un graphique qui ne correspond pas à la nature des données ou à la question étudiée.

**Conséquence :** La représentation peut rendre les comparaisons difficiles ou induire le lecteur en erreur.

**Correction :** Choisir le graphique selon l'objectif : courbes pour les évolutions temporelles, barres pour les comparaisons et histogrammes pour les distributions.

## Règle 19 – Qualité de la palette continue

**Problème :** Une palette de couleurs continues mal choisie peut créer des contrastes artificiels.

**Conséquence :** Certaines valeurs peuvent sembler beaucoup plus différentes qu'elles ne le sont réellement.

**Correction :** Utiliser des palettes séquentielles pour représenter une progression et des palettes divergentes pour distinguer des valeurs autour d'un point central.

## Règle 20 – Éviter les doubles axes

**Problème :** Utiliser deux axes avec des échelles différentes dans un même graphique.

**Conséquence :** Deux séries peuvent sembler évoluer de manière similaire simplement à cause du choix des échelles.

**Correction :** Privilégier des graphiques séparés lorsque les unités ou les ordres de grandeur sont différents.

## Règle 21 – Base des aires

**Problème :** Utiliser une base tronquée dans un graphique en aires.

**Conséquence :** L'importance des variations peut être visuellement exagérée.

**Correction :** Utiliser une base cohérente et adaptée aux valeurs représentées.

## Règle 22 – Rapport hauteur/largeur cohérent

**Problème :** Choisir des proportions inadaptées pour un graphique.

**Conséquence :** Les variations peuvent sembler trop importantes ou trop faibles.

**Correction :** Choisir des dimensions équilibrées qui facilitent la lecture des données.

## Règle 23 – Qualité des classes d'histogramme

**Problème :** Choisir un nombre ou une largeur de classes inadaptés dans un histogramme.

**Conséquence :** La distribution peut être mal représentée et certaines caractéristiques peuvent être masquées.

**Correction :** Choisir des classes adaptées à la quantité de données et à leur distribution.

## Règle 24 – Cohérence des couleurs catégorielles

**Problème :** Utiliser des couleurs différentes pour représenter une même catégorie dans plusieurs graphiques.

**Conséquence :** Le lecteur peut avoir des difficultés à reconnaître les catégories.

**Correction :** Conserver une couleur stable pour chaque catégorie et utiliser une légende claire.

## Règle 25 – Référence zéro pour les valeurs divergentes

**Problème :** Ne pas afficher clairement la référence zéro lorsque les données comportent des valeurs positives et négatives.

**Conséquence :** Il devient difficile de distinguer les augmentations des diminutions.

**Correction :** Afficher clairement la ligne de zéro et utiliser une échelle adaptée aux valeurs positives et négatives.

---

# PARTIE 2 – TABLEAU DE BORD INTERACTIF : ENERGIE FRANCE

## 1. Présentation du projet

Le projet consiste à développer une application interactive avec **R Shiny** afin d'explorer la consommation annuelle d'électricité et de gaz en France.

**Question d'analyse :**

Comment la consommation énergétique varie-t-elle selon les territoires, les secteurs d'activité et les années ?

L'application permet d'étudier :
- L'évolution annuelle de la consommation énergétique.
- Les différences entre les régions et les départements.
- La répartition entre le gaz et l'électricité.
- Les différences de consommation entre les secteurs d'activité.

## 2. Source des données

Les données proviennent de l'Agence ORE.

**Jeu de données :** Consommation annuelle d'électricité et de gaz par département.

Source : https://www.data.gouv.fr/datasets/consommation-annuelle-delectricite-et-gaz-par-departement

**Fichier utilisé :** `DEP_conso_2011_ajd.csv`

## 3. Technologies utilisées

L'application a été développée avec :
- **R** : langage de programmation.
- **Shiny** : création de l'application interactive.
- **dplyr** : manipulation des données.
- **readr** : importation du fichier CSV.
- **ggplot2** : création de graphiques.
- **plotly** : visualisations interactives.
- **DT** : affichage de tableaux interactifs.
- **bslib** : mise en forme de l'interface.
- **scales** : formatage des valeurs.

## 4. Fonctionnement de l'application

L'application est organisée autour d'un panneau de filtres et de quatre onglets d'analyse.

### Les filtres d'analyse

Le panneau latéral permet de personnaliser l'exploration des données.

**Période étudiée :** sélection d'une ou plusieurs années entre 2011 et 2025.

**Type d'énergie :** sélection du gaz, de l'électricité ou de toutes les filières.

**Région :** sélection d'une région pour affiner l'analyse territoriale.

**Département :** sélection d'un département pour étudier plus précisément sa consommation.

**Réinitialiser les filtres :** permet de revenir à la sélection initiale.

### Onglet 1 – Vue générale

![Vue générale de l'application ENERGIE FRANCE](image1energie.png)

La vue générale présente quatre indicateurs principaux :

- Consommation totale.
- Nombre de départements représentés.
- Nombre de sites recensés.
- Nombre d'années sélectionnées.

Elle présente également un graphique en courbes permettant de comparer l'évolution annuelle de la consommation de gaz et d'électricité.

![Répartition énergétique et consommation par secteur](image2energie.png)

Cette capture présente deux visualisations complémentaires :

**Répartition par énergie :** le graphique en anneau compare les parts du gaz et de l'électricité. Dans la vue présentée, le gaz représente 51,4 % et l'électricité 48,6 %.

**Consommation par secteur :** le graphique en barres horizontales compare les consommations de l'industrie, du résidentiel, du tertiaire, de l'agriculture et de la catégorie inconnue.

Ces visualisations permettent de comprendre la répartition de la consommation énergétique.

### Onglet 2 – Territoires

![Classement des 15 départements les plus consommateurs](image3energie.png)

Cet onglet permet de comparer les consommations entre les départements.

Le graphique présente les 15 départements ayant les consommations totales les plus élevées.

Dans la capture présentée, le Nord arrive en première position, suivi des Bouches-du-Rhône et de la Seine-Maritime.

Cette représentation permet d'identifier les territoires ayant les consommations les plus importantes.

![Comparaison de la consommation entre les régions](image4energie.png)

Cette visualisation compare la consommation totale des différentes régions françaises.

Dans la vue présentée, l'Île-de-France arrive en tête, suivie des Hauts-de-France, d'Auvergne-Rhône-Alpes et du Grand Est.

Elle permet de repérer les différences de consommation entre les régions.

### Onglet 3 – Secteurs

![Analyse sectorielle de la consommation énergétique](image5energie.png)

Cet onglet permet d'étudier la consommation énergétique selon les grands secteurs d'activité.

Le graphique présente les catégories suivantes :
- Industrie.
- Résidentiel.
- Tertiaire.
- Agriculture.
- Inconnu.

Dans la vue présentée, l'industrie et le résidentiel représentent les consommations les plus importantes, devant le tertiaire.

Cette représentation facilite la comparaison entre les secteurs.

### Onglet 4 – Données

Cet onglet permet de consulter les données sous forme de tableau interactif.

Il complète les graphiques en donnant accès aux informations utilisées dans l'analyse et permet d'examiner les données correspondant aux filtres sélectionnés.

## 5. Règles d'intégrité graphique appliquées

Les choix de visualisation de l'application s'appuient sur les règles étudiées dans le support GoldenViz.

| Règle | Application dans le projet |
|---|---|
| Règle 17 – Échelle appropriée | Utilisation d'échelles adaptées pour faciliter la comparaison des consommations. |
| Règle 18 – Type de graphique | Courbes pour les évolutions annuelles, barres pour les comparaisons et anneau pour la répartition énergétique. |
| Règle 20 – Éviter les doubles axes | Les comparaisons sont présentées sans double axe afin d'éviter les interprétations trompeuses. |
| Règle 22 – Rapport hauteur/largeur cohérent | Les graphiques disposent d'espaces adaptés pour faciliter la lecture. |
| Règle 24 – Cohérence des couleurs catégorielles | Le gaz est représenté en orange et l'électricité en bleu dans les visualisations énergétiques. |

### Règles non directement mobilisées

Certaines règles sont moins directement concernées par les graphiques choisis :

- **Règle 19 :** aucune palette continue n'est utilisée pour représenter une variable numérique.
- **Règle 21 :** aucun graphique en aires n'est utilisé.
- **Règle 23 :** aucun histogramme n'est utilisé.
- **Règle 25 :** les graphiques présentés ne représentent pas de valeurs positives et négatives autour de zéro.

## 6. Résultats et interprétation

L'exploration des données permet de faire ressortir plusieurs constats dans les captures présentées.

**Répartition énergétique :** le gaz représente 51,4 % de la consommation affichée, contre 48,6 % pour l'électricité. Les deux filières présentent donc des parts relativement proches.

**Différences entre départements :** le classement met en évidence des consommations importantes dans le Nord, les Bouches-du-Rhône et la Seine-Maritime.

**Différences entre régions :** l'Île-de-France présente la consommation totale la plus élevée dans la vue affichée.

**Différences entre secteurs :** l'industrie et le résidentiel présentent les consommations les plus importantes dans le graphique sectoriel.

**Évolution annuelle :** le graphique en courbes permet de comparer les variations annuelles du gaz et de l'électricité. Les filtres permettent d'affiner cette analyse selon la période et le territoire sélectionnés.

Ces observations montrent l'intérêt de croiser les dimensions temporelles, géographiques et sectorielles pour comprendre la consommation énergétique.

## 7. Conclusion

Ce projet a permis de développer un tableau de bord interactif avec R Shiny consacré à l'exploration des consommations d'électricité et de gaz en France.

Les filtres facilitent l'exploration des données et les différentes visualisations permettent de comparer les évolutions annuelles, les territoires et les secteurs d'activité.

Le projet met également en pratique plusieurs règles d'intégrité graphique afin de proposer des représentations lisibles et de limiter les interprétations trompeuses.

## 8. Installation et lancement de l'application

### Prérequis

- R.
- RStudio.

### Installation des packages

Exécuter dans la console RStudio :

```r
install.packages(c(
  "shiny",
  "bslib",
  "readr",
  "dplyr",
  "ggplot2",
  "plotly",
  "DT",
  "scales"
))
```

### Lancement

1. Télécharger le dépôt GitHub.
2. Ouvrir le dossier du projet dans RStudio.
3. Vérifier que `app.R` et `DEP_conso_2011_ajd.csv` sont dans le même dossier.
4. Exécuter :

```r
shiny::runApp()
```

L'application s'ouvre alors dans le navigateur.

---

**Projet réalisé dans le cadre de l'exercice pratique Data Visualization – Université Paris Cité.**

