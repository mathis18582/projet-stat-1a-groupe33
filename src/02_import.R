library(aws.s3)

BUCKET      <- "mathis18582"
FILE_KEY_S3 <- "diffusion/projet/input/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN    = readr::read_delim,
  delim  = ";",
  object = FILE_KEY_S3,
  bucket = BUCKET,
  opts   = list("region" = "")
)