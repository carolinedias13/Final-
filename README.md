# Eastern Cottontail What-If Simulator

## Project overview

This project answers: **How might eastern cottontail abundance change under baseline,
habitat-loss, and higher-mortality assumptions?** It implements a small, deterministic,
density-dependent population model using observations reported by Hunt et al. (2014),
*Urban Ecosystems* 17:547-560.

The project is educational and the output is illustrative: it is **not** a validated
field forecast. Apparent survival from the published literature may include emigration,
and fitted recruitment combines surviving young with immigration.

## Languages and files

- **Python**: primary implementation, CSV input/output, validation, and plots.
- **R**: independent implementation that produces matching scenario and fit tables.
- **Bash**: single-command project runner.
- **Data**: `observed_cottontails.csv` supplies the 2010–2012 population estimates.

The repository includes unit tests and a Makefile for repeatable setup and verification.

## Quick start

From the repository root:

```bash
python3 -m pip install -r requirements.txt
python3 "Python Code"
```

Or use the Bash entry point:

```bash
chmod +x run_project.sh
./run_project.sh python
./run_project.sh both results
./run_project.sh --help
```

The included `observed_cottontails.csv` contains the three known population estimates.
Its standard-error and density fields are set to `0` because verified values were not
supplied in this repository. Replace them with source-verified values before using
ecological graphs or results.

You can select another input or output location:

```bash
python3 "Python Code" --input observed_cottontails.csv --output-dir results
```

## R

With R and Rscript installed:

```bash
Rscript "R- Code" observed_cottontails.csv results
```

The R script writes the corresponding `R_*.csv` and `R_*.png` files.
When R is unavailable, `./run_project.sh both` still completes the Python run.

## Tests

```bash
make test
# or
python3 -m unittest -v test_python_code.py
```

The tests cover recruitment fitting, parameter validation, projection length,
year range, and nonnegative populations.

## Model inputs and assumptions

| Parameter | Value | Source |
|---|---:|---|
| Survival | 0.304 | Published Hunt et al. estimate |
| Carrying capacity | 1.5 x maximum observation | Modeling assumption |
| Habitat scenario | K x 0.65 | 35% lower assumed K |
| Mortality scenario | survival x 0.75 | 25% relative survival reduction |
| Forecast horizon | 10 years | Modeling assumption |

Recruitment is fitted from observed transitions by least squares. The model equation is:

```text
N_next = survival * N + recruitment * N * max(0, 1 - N / K)
```

Recruitment represents surviving young plus immigration, not an independently measured
birth rate.

## Outputs

Running the Python implementation produces:

- `scenario_results.csv`: projected population by year and scenario.
- `model_fit.csv`: fitted versus observed transitions and residuals.
- `observed_population.png`: published estimates with error bars.
- `scenario_comparison.png`: all three modeled scenario curves.

The R implementation adds the `R_` prefix to each equivalent CSV/PNG filename.

## Requirements

- Python 3 and `matplotlib`.
- R and `Rscript` are optional; the Python implementation runs independently.
- Bash is optional and used only for `run_project.sh`.
