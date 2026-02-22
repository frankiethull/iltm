
<!-- README.md is generated from README.Rmd. Please edit that file -->

# iltm

iLTM: Integrated Large Tabular Model with R

## Setup

``` r
pak::pak("frankiethull/iltm")

iltm::create_iltm_env()
iltm::use_iltm_env()
iltm::install_iltm_dependencies()
```

## Example

``` r
library(iltm)
library(rsample)
iltm::use_iltm_env()

corn_data <- maize::corn_data

corn_splits <- initial_validation_split(corn_data)
train <- training(corn_splits)
validate <- validation(corn_splits)
test <- testing(corn_splits)
```

### Classification

``` r
fit_cls <- iltm_fit(
  train |> dplyr::select(-type), train$type,
  device = "cpu",
  fit_max_time = 60 * 5
)

class_preds <- iltm_predict(fit_cls, test |> dplyr::select(-type))

class_preds |> head()
#> [1] "Sweet"   "Popcorn" "Sweet"   "Sweet"   "Popcorn" "Sweet"
```

``` r
class_probs <- iltm_predict(fit_cls, test |> dplyr::select(-type), type = "proba")

class_probs |> head()
#>             [,1]       [,2]      [,3]
#> [1,] 0.014763929 0.03454137 0.9506947
#> [2,] 0.006274726 0.56149942 0.4322259
#> [3,] 0.028629273 0.39489651 0.5764742
#> [4,] 0.015251781 0.11740022 0.8673480
#> [5,] 0.030936034 0.63313806 0.3359259
#> [6,] 0.017440207 0.21403857 0.7685212
```

### Regression

iLTM provides various checkpoints with the default being
`"xgbrconcat" (default): Robust preprocessing + XGBoost embeddings + concatenation`.
Below showcases `"catb": CatBoost embeddings only` checkpoints. Many
arguments can be passed to the iLTM python module, see
(here)\[<https://github.com/AI-sandbox/iLTM?tab=readme-ov-file#model-checkpoints>\].

``` r
fit_reg <- iltm_fit(
  train |> dplyr::select(-height, -type), train$height, 
  problem_type = "regression", 
  device = "cpu", 
  checkpoint = "catb",
  fit_max_time = 60
)

preds <- iltm_predict(fit_reg, test |> dplyr::select(-height, -type))

preds |> head()
#> [1] 51.04382 70.97109 66.11724 59.56317 67.72984 51.04382
```
