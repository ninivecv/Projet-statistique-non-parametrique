# Évaluation d’un programme de formation

Ce projet examine les résultats d’un programme de formation dont les participantes et participants ont été répartis entre quatre intensités. Le rapport décrit l’évolution des scores de compétence, compare les changements entre groupes et étudie si l’amélioration observée au niveau 3 se retrouve dans une cohorte indépendante. Les données sont simulées à des fins pédagogiques.

## Structure du dépôt

``` text
.
├── data/
│   ├── raw/                 # Fichiers sources
│   └── processed/           # Fichiers préparés pour l’analyse
├── scripts/
│   └── preparer_donnees.R   # Préparation des données
├── index.qmd                # Rapport Quarto et analyses
├── index.html               # Rendu HTML existant
├── index_files/             # Figures et ressources du rendu
├── Consignes.pdf
└── Notes de cours/          # Chapitres 01 à 11
```

## Données et préparation

L’étude principale contient 120 personnes réparties entre les intensités 0 à 3, avec des scores initial, à la semaine 4 et à la semaine 8. La cohorte indépendante comprend 65 nouvelles personnes de niveau 3, mesurées au début et à la semaine 8. Les scores sont sur une échelle de 0 à 100.

Les fichiers sources sont conservés dans `data/raw/`. Le script `scripts/preparer_donnees.R` calcule les changements individuels et écrit les fichiers préparés dans `data/processed/`. Les changements sont arrondis à une décimale. Pour les préparer depuis la racine du dépôt, exécuter :

``` sh
Rscript scripts/preparer_donnees.R
```

## Analyses et rendu

Le rapport `index.qmd` présente un résumé, les méthodes, les réponses aux six questions d’analyse et une recommandation finale. Il couvre notamment les comparaisons de rangs, l’évolution de mesures appariées, les associations avec l’intensité, une comparaison de Welch et de Wilcoxon ainsi qu’un bootstrap de la médiane de la cohorte de validation.

Après la préparation des données, rendre le rapport HTML avec Quarto depuis la racine du dépôt :

``` sh
quarto render index.qmd
```

Le projet utilise R et les paquets `tidyverse`, `knitr`, `dplyr`, `readr`, `ggplot2` et `boot`. Les versions requises ne sont pas fixées dans le dépôt.

## Reproductibilité et limites

Le rapport fixe la graine aléatoire à `2026` et utilise `6 000` rééchantillonnages bootstrap. L’ordre recommandé est de préparer les données, puis de rendre `index.qmd`.

Les analyses sont observationnelles et ne démontrent pas un effet causal. La cohorte de validation ne comprend que des personnes de niveau 3, elle ne permet donc pas de comparer les quatre intensités. Le suivi s’arrête à huit semaines. Le rapport examine aussi les ex æquo, les distributions asymétriques et les valeurs atypiques. Aucun fichier de verrouillage des versions de paquets n’est présent dans le dépôt.
