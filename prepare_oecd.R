# Recreate the small OECD CSV from the group's original workbook.
# Run from this folder with: Rscript prepare_oecd.R
# These are the same cells selected in the original Join Data project.
library(readxl)
library(readr)
library(dplyr)

pisa_raw <- read_excel(
  "data/oecd_pisa2025_chapter4.xlsx",
  sheet = "Table I.B1.4.61",
  range = "A11:DQ102",
  col_names = paste0("V", 1:121),
  col_types = "text",
  na = c("", "m")
)

pisa <- pisa_raw |>
  filter(!is.na(V1)) |>
  transmute(
    country_raw = V1,
    science_never = as.numeric(V92),
    science_never_se = as.numeric(V93),
    science_yearly = as.numeric(V95),
    science_yearly_se = as.numeric(V96),
    science_monthly = as.numeric(V98),
    science_monthly_se = as.numeric(V99),
    science_weekly = as.numeric(V101),
    science_weekly_se = as.numeric(V102),
    science_daily = as.numeric(V104),
    science_daily_se = as.numeric(V105),
    science_never_adjusted = as.numeric(V107),
    science_never_adjusted_se = as.numeric(V108),
    science_daily_adjusted = as.numeric(V119),
    science_daily_adjusted_se = as.numeric(V120)
  )



# Stop if the source population labels changed or duplicated.
stopifnot(nrow(pisa) == 91, !anyDuplicated(pisa$country_raw))
write_csv(pisa, "data/pisa_learning_scores.csv")
