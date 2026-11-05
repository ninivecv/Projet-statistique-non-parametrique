# Directives pour Codex

## Objectif du dépôt

Produire un rapport scientifique reproductible en français pour le projet d'évaluation du programme de formation. Le code doit respecter la consigne du cours : analyses non paramétriques pour les questions 1 à 4 et 6; la question 5 compare explicitement une approche paramétrique et une approche non paramétrique.

## Travail avec Git

- Codex peut créer un commit local lorsque le travail demandé est prêt.
- Ne jamais exécuter `git push`, `git pull`, `git fetch`, ouvrir une PR, ni modifier la configuration distante.
- Avant un commit, examiner `git status` et le diff. Ne committer que les fichiers produits ou explicitement modifiés pour la tâche.
- Ne jamais inclure les données brutes, `.Rhistory`, `.RData`, `.Rproj.user`, `.DS_Store`, ni les sorties générées sauf demande explicite.
- Utiliser un message de commit descriptif en français ou selon le style existant.

## Méthodes et interprétation

- Respecter la structure des données : mesures répétées pour les analyses intra-individuelles, groupes indépendants pour les comparaisons d'intensité.
- Distinguer les comparaisons de localisation, de distributions entières, de dispersion, les changements appariés et les tendances ordonnées.
- Ne pas présenter une association observée comme un effet causal.
- Signaler les hypothèses, les ex æquo, les valeurs atypiques, la multiplicité et les analyses exploratoires.
- Pour la validation bootstrap, rééchantillonner les personnes (lignes complètes), fixer et documenter une graine, et utiliser au moins 5 000 réplications.
- Ne pas inventer de résultats ni d'interprétations. Les valeurs calculées doivent provenir des données du dépôt; les conclusions scientifiques restent à valider par l'équipe.

## Exécution

Le rapport principal est `rapport.qmd`; les données sources sont dans `data/raw/`. Garder les chemins relatifs au dépôt et éviter toute dépendance à un chemin local personnel.

## Protection et préparation des données

- Ne jamais modifier, remplacer ou enregistrer par-dessus un fichier dans `data/raw/`.
- Conserver les données sources dans `data/raw/` et les fichiers transformés dans `data/processed/`.
- Après chaque transformation des jeux de données, produire les deux fichiers nommés exactement `data/processed/etude_principale_processed.csv` et `data/processed/cohorte_validation_processed.csv` (mettre à jour les deux pour que le dossier traité reste cohérent).
- Effectuer les transformations par `scripts/preparer_donnees.R`; faire lire au rapport les fichiers traités, pas les fichiers bruts.
- Ne jamais inclure les fichiers de `data/raw/` dans un commit. Les fichiers traités peuvent être mis à jour lorsque la transformation change.
