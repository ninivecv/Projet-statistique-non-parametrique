# Prépare les jeux de données d'analyse sans modifier les fichiers sources.
# Exécuter depuis la racine du projet : Rscript scripts/preparer_donnees.R

library(readr)
library(dplyr)

chemin_raw <- "data/raw"
chemin_processed <- "data/processed"

dir.create(chemin_processed, recursive = TRUE, showWarnings = FALSE)

etude_principale_processed <- read_csv(
  file.path(chemin_raw, "etude_principale.csv"),
  show_col_types = FALSE
) |>
  mutate(
    changement_4 = round(score_semaine4 - score_initial, 1),
    changement_8 = round(score_semaine8 - score_initial, 1)
  )

cohorte_validation_processed <- read_csv(
  file.path(chemin_raw, "cohorte_validation_bootstrap.csv"),
  show_col_types = FALSE
) |>
  mutate(changement_8 = round(score_semaine8 - score_initial, 1))

write_csv(
  etude_principale_processed,
  file.path(chemin_processed, "etude_principale_processed.csv")
)

write_csv(
  cohorte_validation_processed,
  file.path(chemin_processed, "cohorte_validation_processed.csv")
)
