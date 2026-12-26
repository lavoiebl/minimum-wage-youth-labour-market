# Provincial Minimum Wages and Youth Labour-Market Outcomes in Canada

[![Notebook smoke check](https://github.com/lavoiebl/minimum-wage-youth-labour-market/actions/workflows/notebook-smoke-check.yml/badge.svg)](https://github.com/lavoiebl/minimum-wage-youth-labour-market/actions/workflows/notebook-smoke-check.yml)

This project examines how provincial minimum-wage changes are associated with labour-market outcomes for Canadian adults aged 20–24 relative to adults aged 30–54. It links Statistics Canada Labour Force Survey public-use microdata to historical minimum-wage rates and provincial CPI to construct a survey-weighted monthly panel covering 10 provinces from 2006 to 2025. The analysis uses province and month fixed effects to estimate associations for five youth–prime-age outcome gaps, with Webb wild cluster bootstrap inference for the three main rate outcomes given the small number of provincial clusters.

In the baseline model, a 10% higher real minimum wage was associated with a 0.40 percentage-point decline in the youth-minus-prime-age employment-rate gap. The estimate was imprecise (Webb bootstrap p = 0.213).

[Executed notebook](notebooks/minimum_wage_youth_labour_market_analysis.ipynb) · [Results tables](tables/)

## Research question

How are changes in provincial minimum wages associated with employment, labour-force participation, unemployment, weekly hours, and real hourly wages among young adults relative to prime-age workers?

The main youth group is ages 20–24 and the comparison group is ages 30–54. Ages 20–24 are used because the public-use LFS age categories do not permit a clean ages-18–24 definition.

## Key results

The estimates are suggestive, not conclusive. Employment and participation estimates are generally negative, unemployment estimates are less stable but often positive, weekly-hours estimates are weak or null, and real-wage estimates are positive but imprecise.

The baseline models imply the following changes in the youth-minus-prime-age outcome gap for a 10% increase in the real minimum wage:

| Outcome gap | Implied change | Province-clustered p-value | Webb bootstrap p-value |
|---|---:|---:|---:|
| Employment rate | -0.397 percentage points | 0.135 | 0.213 |
| Participation rate | -0.292 percentage points | 0.140 | 0.166 |
| Unemployment rate | +0.161 percentage points | 0.370 | 0.430 |
| Weekly hours | -0.050 hours | 0.815 | — |
| Real hourly wage | +0.124 2025 dollars per hour | 0.671 | — |

None of these baseline estimates provides sufficiently precise evidence for a strong causal conclusion. Full baseline, bootstrap, and robustness results are available in [`tables/`](tables/).

## Visual overview

![Monthly employment rates for youth and prime-age workers](figures/national_employment_rates_2006_2025.png)

![Youth-minus-prime-age employment-rate gap](figures/national_youth_prime_employment_gap.png)

Additional provincial minimum-wage trends are available in [`figures/real_minimum_wage_by_province.png`](figures/real_minimum_wage_by_province.png).

## Data sources

- [Statistics Canada Labour Force Survey Public Use Microdata File](https://www150.statcan.gc.ca/n1/en/catalogue/71M0001X)
- [Government of Canada historical minimum-wage rates](https://open.canada.ca/data/en/dataset/390ee890-59bb-4f34-a37c-9732781ef8a0)
- [Statistics Canada Consumer Price Index, Table 18-10-0004-01](https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1810000401)

Raw and respondent-level data are not included. The notebook downloads the required public source files during execution. See [`docs/DATA_SOURCES.md`](docs/DATA_SOURCES.md) and [`data/README.md`](data/README.md).

Statistics Canada data are used under the [Statistics Canada Open Licence](https://www.statcan.gc.ca/en/terms-conditions/open-licence). Historical minimum-wage data are provided by Employment and Social Development Canada under the [Open Government Licence - Canada](https://open.canada.ca/en/open-government-licence-canada).

## Methods

The project:

1. Cleans monthly LFS public-use microdata for 2006–2025.
2. Constructs survey-weighted province-month outcomes for ages 20–24 and ages 30–54.
3. Matches the provincial minimum wage in effect during each survey month.
4. Converts minimum wages and hourly wages to 2025 provincial dollars using monthly CPI.
5. Constructs youth-minus-prime-age outcome gaps.
6. Estimates two-way fixed-effects models with province and month fixed effects.
7. Uses province-clustered standard errors and Webb wild-cluster-bootstrap inference for the main employment, participation, and unemployment gap models.
8. Tests robustness by excluding March 2020–December 2021, adding province-specific linear trends, and estimating lagged minimum-wage specifications.

## SQL and DuckDB

DuckDB SQL is a supporting validation and reporting layer, not the primary empirical method. It demonstrates CTEs, joins, aggregations, year extraction, and window functions while checking panel dimensions, duplicate keys, missing values, annual group summaries, and 1-, 3-, and 6-month minimum-wage lags.

## Reproducibility

The executed notebook is [`notebooks/minimum_wage_youth_labour_market_analysis.ipynb`](notebooks/minimum_wage_youth_labour_market_analysis.ipynb).

The complete notebook was executed in Google Colab from a clean R runtime. All 367 code cells ran and the final notebook audit passed 13 of 13 checks.

The recommended environment is Google Colab with an R runtime:

1. Open the notebook in Colab.
2. Select an R runtime and begin with a fresh session.
3. Run the notebook from top to bottom.
4. Confirm the final message reports `FINAL NOTEBOOK AUDIT PASSED: 13 of 13 checks passed.`

Package setup and detailed troubleshooting instructions are provided in [`scripts/setup_packages.R`](scripts/setup_packages.R) and [`docs/REPRODUCIBILITY.md`](docs/REPRODUCIBILITY.md). A GitHub Actions smoke check verifies that the committed notebook is valid JSON, contains no error outputs, has all code cells executed, includes the SQL section, and ends with the successful audit message.

## Repository structure

```text
.
├── .github/
│   └── workflows/notebook-smoke-check.yml
├── data/README.md
├── docs/
│   ├── DATA_SOURCES.md
│   └── REPRODUCIBILITY.md
├── figures/
│   ├── README.md
│   └── three presentation-ready PNG figures
├── notebooks/
│   └── minimum_wage_youth_labour_market_analysis.ipynb
├── scripts/
│   ├── setup_packages.R
│   └── validate_notebook.py
├── tables/
│   ├── README.md
│   └── aggregate results and SQL summaries
├── .gitignore
├── LICENSE
├── README.md
└── requirements-r.txt
```

## Limitations

- Public-use LFS age categories require ages 20–24 rather than exactly ages 18–24.
- Province-level policy variation does not measure each worker's direct minimum-wage exposure.
- Ten provincial clusters limit statistical power.
- Province and month fixed effects cannot remove every time-varying confounder.
- Results are associative and statistically imprecise.
- Reproduction depends on continued availability and stability of external data sources.

## License and author

Original code and documentation are available under the MIT License. Source datasets remain subject to their providers' terms and licences.

Author: [lavoiebl](https://github.com/lavoiebl)
