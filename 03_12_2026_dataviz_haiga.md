
# DATA VISUALIZATION – ENERGIE FRANCE

**Étudiante :** Haiga  
**Formation :** BUT 3 Sciences des données FA  VCOD GROUPE 33 – Université Paris Cité  
**Date :** 03 décembre 2026

# PARTIE 1 – INTÉGRITÉ DES VISUALISATIONS

## Introduction

Une visualisation permet de comprendre plus facilement des données. Mais si un graphique est mal construit, il peut donner une mauvaise impression des résultats.

Dans cette partie, je présente les règles 17 à 25 du support GoldenViz. Pour chaque règle, j'explique le problème, ses conséquences et comment l'éviter.

Support : https://goldenviz.org/fr/integrity.html

## Règle 17 – Échelle appropriée

**Problème :** Une échelle mal choisie peut donner l'impression que les différences entre les valeurs sont plus grandes ou plus petites qu'elles ne le sont réellement.

**Conséquence :** Le lecteur risque de mal comprendre les écarts entre les données.

**Correction :** Choisir une échelle adaptée. Pour un graphique en barres, il est généralement préférable de commencer à zéro.

## Règle 18 – Type de graphique

**Problème :** Utiliser un graphique qui ne correspond pas aux données.

**Conséquence :** Les informations deviennent plus difficiles à comprendre et les comparaisons peuvent être trompeuses.

**Correction :** Choisir le graphique selon ce que l'on veut montrer : une courbe pour une évolution, des barres pour comparer des catégories et un histogramme pour observer une distribution.

## Règle 19 – Qualité de la palette continue

**Problème :** Utiliser des couleurs mal choisies pour représenter des valeurs numériques.

**Conséquence :** Certaines différences peuvent sembler plus importantes qu'elles ne le sont.

**Correction :** Choisir une palette progressive et facile à lire. Les couleurs doivent permettre de comprendre les niveaux de valeurs.

## Règle 20 – Éviter les doubles axes

**Problème :** Présenter deux séries avec deux axes différents sur le même graphique.

**Conséquence :** Les deux séries peuvent sembler évoluer de la même façon alors que ce n'est pas forcément le cas.

**Correction :** Utiliser de préférence deux graphiques séparés lorsque les unités ou les échelles sont différentes.

## Règle 21 – Base des aires

**Problème :** Utiliser une base incorrecte dans un graphique en aires.

**Conséquence :** Les surfaces peuvent donner une impression exagérée des variations.

**Correction :** Choisir une base adaptée et vérifier que les surfaces représentent correctement les valeurs.

## Règle 22 – Rapport hauteur/largeur cohérent

**Problème :** Donner au graphique des proportions trop grandes ou trop petites.

**Conséquence :** Les évolutions peuvent sembler plus fortes ou plus faibles qu'elles ne le sont.

**Correction :** Choisir des dimensions équilibrées pour que les graphiques soient faciles à lire.

## Règle 23 – Qualité des classes d'histogramme

**Problème :** Choisir trop ou trop peu de classes dans un histogramme.

**Conséquence :** La répartition des données peut être difficile à comprendre. Certaines informations peuvent disparaître.

**Correction :** Choisir un nombre de classes adapté aux données et vérifier que la distribution reste lisible.

## Règle 24 – Cohérence des couleurs catégorielles

**Problème :** Changer les couleurs d'une même catégorie d'un graphique à l'autre.

**Conséquence :** Le lecteur peut avoir du mal à reconnaître les catégories.

**Correction :** Garder les mêmes couleurs pour les mêmes catégories dans tous les graphiques.

## Règle 25 – Référence zéro pour les valeurs divergentes

**Problème :** Ne pas montrer clairement la valeur zéro lorsqu'un graphique contient des valeurs positives et négatives.

**Conséquence :** Il devient plus difficile de distinguer les augmentations et les diminutions.

**Correction :** Faire apparaître clairement la ligne zéro et choisir une échelle adaptée.

---

# PARTIE 2 – TABLEAU DE BORD INTERACTIF : ENERGIE FRANCE

## 1. Présentation du projet

Pour cette partie, j'ai choisi le jeu de données sur la consommation d'électricité et de gaz en France.

J'ai réalisé une application interactive avec **R Shiny**.

La question à laquelle je souhaite répondre est :

**Comment la consommation énergétique varie-t-elle selon les territoires, les secteurs d'activité et les années ?**

Avec cette application, on peut comparer les consommations, observer leur évolution et explorer les différences entre les régions et les départements.

## 2. Source des données

Les données utilisées viennent de l'Agence ORE.

**Jeu de données :** Consommation annuelle d'électricité et de gaz par département.

Lien : https://www.data.gouv.fr/datasets/consommation-annuelle-delectricite-et-gaz-par-departement

**Fichier utilisé :** `DEP_conso_2011_ajd.csv`

## 3. Outils utilisés

Pour réaliser ce projet, j'ai utilisé :

- **R** pour programmer et préparer les données.
- **Shiny** pour créer l'application interactive.
- **dplyr** pour manipuler les données.
- **readr** pour importer le fichier CSV.
- **ggplot2** pour créer les graphiques.
- **plotly** pour rendre les graphiques interactifs.
- **DT** pour afficher les données dans un tableau.
- **bslib** pour personnaliser l'interface.
- **scales** pour présenter les valeurs plus clairement.

## 4. Fichiers du projet

Le dépôt GitHub contient les fichiers nécessaires pour utiliser l'application :

- **app.R** : fichier contenant le code source complet de l'application R Shiny.
- **DEP_conso_2011_ajd.csv** : fichier contenant les données de consommation d'électricité et de gaz utilisées dans le projet.
- **image1energie.png à image6energie.png** : captures d'écran présentant les différentes parties de l'application.

Les fichiers `app.R` et `DEP_conso_2011_ajd.csv` doivent être placés dans le même dossier pour permettre le lancement de l'application.

## 5. Présentation de l'application

L'application contient un panneau de filtres et plusieurs onglets pour explorer les données.

### Les filtres

Dans le panneau de gauche, plusieurs filtres permettent de choisir les données à afficher.

- **Année :** choisir la période que l'on souhaite étudier.
- **Type d'énergie :** choisir le gaz, l'électricité ou les deux.
- **Région :** sélectionner une région.
- **Département :** sélectionner un département.
- **Réinitialisation :** revenir aux filtres de départ.

Ces filtres permettent de modifier les graphiques selon les choix effectués et de faire des comparaisons plus précises.

### Onglet 1 – Vue générale

![Capture 1 – Vue générale de l'application](image1energie.png)

Cette première capture montre la page d'accueil de l'application.

On y retrouve quatre indicateurs :

- La consommation totale.
- Le nombre de départements.
- Le nombre de sites.
- Le nombre d'années sélectionnées.

Un graphique en courbes permet aussi de suivre l'évolution de la consommation de gaz et d'électricité au fil des années.

![Capture 2 – Répartition par énergie et consommation par secteur](image2energie.png)

Cette deuxième capture présente deux graphiques.

Le premier est un graphique en anneau qui compare la part du gaz et celle de l'électricité. Dans la vue présentée, le gaz représente 51,4 % et l'électricité 48,6 %.

Le deuxième graphique compare la consommation selon les secteurs : industrie, résidentiel, tertiaire, agriculture et catégorie inconnue.

Ces deux graphiques permettent de mieux voir la répartition de la consommation énergétique.

### Onglet 2 – Territoires

![Capture 3 – Classement des 15 départements les plus consommateurs](image3energie.png)

Cette capture présente les 15 départements qui consomment le plus.

Dans le résultat affiché, le Nord arrive en première position, suivi des Bouches-du-Rhône et de la Seine-Maritime.

Ce classement permet de repérer rapidement les départements ayant les consommations les plus importantes.

![Capture 4 – Comparaison entre les régions](image4energie.png)

Ce graphique compare la consommation totale entre les régions françaises.

Dans la vue présentée, l'Île-de-France arrive en tête, suivie des Hauts-de-France, d'Auvergne-Rhône-Alpes et du Grand Est.

Il permet de voir les différences de consommation entre les régions.

### Onglet 3 – Secteurs

![Capture 5 – Consommation par secteur d'activité](image5energie.png)

Cette capture présente la consommation selon les différents secteurs d'activité.

On retrouve :

- L'industrie.
- Le résidentiel.
- Le tertiaire.
- L'agriculture.
- La catégorie inconnue.

Dans le graphique affiché, l'industrie et le résidentiel représentent les consommations les plus importantes, devant le tertiaire.

Cette vue permet de comparer plus facilement les secteurs.

### Onglet 4 – Données

![Capture 6 – Tableau des données](image6energie.png)

Cette dernière capture montre le tableau de données de l'application.

Il permet de consulter les informations utilisées pour construire les graphiques. On peut ainsi retrouver les données et examiner plus précisément les résultats.

Cette partie complète les graphiques : elle permet de passer d'une vue visuelle à une consultation plus détaillée des données.

## 6. Règles d'intégrité graphique utilisées

Pour construire mon tableau de bord, j'ai fait attention à plusieurs règles étudiées dans le support GoldenViz.

| Règle | Application dans mon projet |
|---|---|
| Règle 17 – Échelle appropriée | Les échelles sont choisies pour faciliter la comparaison des consommations. |
| Règle 18 – Type de graphique | J'utilise des courbes pour les évolutions, des barres pour les comparaisons et un anneau pour la répartition. |
| Règle 20 – Éviter les doubles axes | Les graphiques ne reposent pas sur deux axes différents pour comparer les séries. |
| Règle 22 – Rapport hauteur/largeur cohérent | Les graphiques sont présentés dans des dimensions qui facilitent leur lecture. |
| Règle 24 – Cohérence des couleurs catégorielles | Le gaz est représenté en orange et l'électricité en bleu pour les reconnaître facilement. |

### Les autres règles

Les règles 19, 21, 23 et 25 sont moins directement concernées par les graphiques de mon application :

- La règle 19 concerne surtout les palettes continues de couleurs.
- La règle 21 concerne les graphiques en aires, que je n'ai pas utilisés.
- La règle 23 concerne les histogrammes, qui ne sont pas présents dans mon tableau de bord.
- La règle 25 concerne les valeurs positives et négatives autour de zéro.

## 7. Résultats et observations

En regardant les graphiques, plusieurs observations ressortent.

**La répartition entre les énergies :** dans la vue présentée, le gaz représente 51,4 % et l'électricité 48,6 %. Les deux parts sont donc assez proches.

**Les départements :** le classement montre que le Nord, les Bouches-du-Rhône et la Seine-Maritime font partie des départements ayant les consommations les plus élevées dans la sélection affichée.

**Les régions :** l'Île-de-France arrive en première position dans la comparaison présentée.

**Les secteurs :** l'industrie et le résidentiel sont les secteurs qui ressortent le plus dans le graphique.

**L'évolution dans le temps :** le graphique en courbes permet de comparer les variations du gaz et de l'électricité selon les années.

Les filtres sont utiles pour approfondir ces observations et vérifier si les résultats changent selon la période ou le territoire choisi.

Il faut toutefois garder à l'esprit que les consommations totales dépendent aussi de la taille des territoires et du nombre de sites. Une consommation totale élevée ne signifie donc pas forcément qu'un habitant consomme davantage.

## 8. Conclusion

Ce travail m'a permis de réaliser une application interactive avec R Shiny et de mettre en pratique les notions vues en cours.

J'ai pu travailler sur des données réelles concernant la consommation d'électricité et de gaz en France.

Les filtres et les graphiques permettent d'explorer les données sous plusieurs angles : les années, les régions, les départements et les secteurs d'activité.

J'ai également fait attention à plusieurs règles d'intégrité graphique pour que les résultats soient plus faciles à lire et à comprendre.

## 9. Installation et lancement de l'application

### Prérequis

Il faut avoir installé R et RStudio.

### Installer les packages

Dans la console RStudio, exécuter :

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

### Lancer l'application

1. Télécharger le dépôt GitHub.
2. Ouvrir le dossier du projet dans RStudio.
3. Vérifier que le fichier `app.R` et le fichier `DEP_conso_2011_ajd.csv` sont dans le même dossier.
4. Exécuter la commande :

```r
shiny::runApp()
```

L'application s'ouvrira dans le navigateur.

---

**Projet réalisé dans le cadre de l'exercice pratique Data Visualization – Université Paris Cité.**



