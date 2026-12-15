loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

loto$jour_de_tirage <- str_trim(loto$jour_de_tirage)

loto <- loto[, -c(4, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50)]

write.csv(loto, "loto.csv", row.names = FALSE)

BUCKET_OUT      <- "mathis18582"
FILE_KEY_OUT_S3 <- "diffusion/projet/input/loto.csv"

aws.s3::s3write_using(
  loto,
  FUN = readr::write_csv,
  object = FILE_KEY_OUT_S3,
  bucket = BUCKET_OUT,
  opts = list("region" = "")
)