# binders between Python, R, and venv dependency helpers
# ------------------------------------------------------

#' Create Virtual Environment Wrapper
#'
#' @param envname virtual environment to create
#' @param ... additional passes for `create_virtualenv`
#'
#' @return creation of virtual environment
#' @export
create_iltm_env <- \(envname = "iltm", ...) {
  reticulate::virtualenv_create(envname, ...)
}

#' Use Virtual Environment Wrapper
#'
#' @param envname virtual environment to use
#' @param ...  additional passes for `use_virtualenv`
#'
#' @return sets environment to virtualenv
#' @export
use_iltm_env <- \(envname = "iltm", ...) {
  reticulate::use_virtualenv(envname, ...)
}

#' Install iltm
#'
#' @param envname virtual environment name
#' @param method  method defaults to "auto"
#' @param ...     additional passes for `py_install`
#'
#' @return installs to "iltm" env by default
#' @export
install_iltm_dependencies <- \(envname = "iltm", method = "auto", ...) {
  reticulate::py_install(
    "iltm",
    envname = envname,
    method = method,
    ...
  )
}
