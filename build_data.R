library(tidyverse)
library(refugees)
library(countrycode)

unhcr_refugees <- refugees::population |>
  mutate(date = ymd(year, truncated = 2), .after = "year") |>
  mutate(
    coo_region = countrycode(
      coo_iso,
      origin = "iso3c",
      destination = "unhcr.region",
      # These three country codes don't have UNHCR regions for either
      # political or practical reasons:
      # - TIB: Tibet (disbuted territory)
      # - UNK: Unknown origin
      # - XXA: Stateless
      custom_match = c("TIB" = NA, "UNK" = NA, "XXA" = NA)
    ),
    .after = "coo_iso"
  ) |>
  mutate(
    coa_region = countrycode(
      coa_iso,
      origin = "iso3c",
      destination = "unhcr.region",
      custom_match = c("UNK" = NA)
    ),
    .after = "coa_iso"
  )

readr::write_csv(refugees::population, "data/unhcr_refugees.csv")
