
<!-- README.md is generated from README.Rmd. Please edit that file -->

# iltm

iLTM: Integrated Large Tabular Model with R. This package contains
reticulate bindings for this paper, <https://arxiv.org/abs/2511.15941>.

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
#> [1] "Sweet" "Sweet" "Sweet" "Sweet" "Sweet" "Sweet"
```

``` r
class_probs <- iltm_predict(fit_cls, test |> dplyr::select(-type), type = "proba")

class_probs |> head()
#>             [,1]       [,2]      [,3]
#> [1,] 0.029201634 0.38224605 0.5885524
#> [2,] 0.022305554 0.31152385 0.6661706
#> [3,] 0.033279695 0.26041818 0.7063022
#> [4,] 0.013442810 0.08390059 0.9026566
#> [5,] 0.011992792 0.12290910 0.8650981
#> [6,] 0.004758118 0.01401671 0.9812252
```

### Regression

iLTM provides various checkpoints with the default being
`"xgbrconcat" (default): Robust preprocessing + XGBoost embeddings + concatenation`.

Below showcases `"catb": CatBoost embeddings only` checkpoints. Many
arguments can be passed to the iLTM python module, see
[here](https://github.com/AI-sandbox/iLTM?tab=readme-ov-file#model-checkpoints).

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
#> [1] 62.05404 65.50494 72.13055 64.06810 65.50494 65.95905
```
