#' Fit iltm Tabular Foundation Model
#'
#' @param X training data
#' @param data a dataset
#' @param problem_type either "classification" or "regression"
#' @param fit_max_time  time limit for model fitting
#' @param ... for iltm additional hyperparameters such as `batch_size`
#'
#' @returns a iltm fit
#'
#' @export
iltm_fit <- \(
  X,
  y,
  fit_max_time = fit_max_time, 
  problem_type = "classification",
  ...
) {

  if(problem_type == "classification"){
  cls <- iltm$iLTMClassifier(...)

  fit <- cls$fit(
    X, y,
    fit_max_time = fit_max_time
  )
} else if(problem_type == "regression"){
  reg <- iltm$iLTMRegressor(...)

  fit <- reg$fit(
    X, y,
    fit_max_time = fit_max_time
  )
}

  return(fit)
  }