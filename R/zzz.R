iltm <- NULL

.onLoad <- function(libname, pkgname) {
  iltm <<- reticulate::import(
    "iltm",
    delay_load = TRUE
  )
}
