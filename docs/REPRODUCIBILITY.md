# Reproducibility guide

## Validated environment

The committed notebook was executed successfully in Google Colab using an R runtime. The completed run contained 458 cells, including 367 executed code cells, zero error outputs, and a final 13-of-13 validation pass.

A complete clean run requires internet access, temporary disk space for monthly LFS files, and enough time for downloads, panel construction, and 9,999-replication wild-cluster-bootstrap inference.

The executed notebook directly records the following validated environment versions:

| Component | Version |
|---|---|
| R | 4.6.0 |
| DuckDB R package | 1.5.4.3 |
| `fwildclusterboot` | 0.14.3 |
| `dqrng` | 0.4.1 |

The remaining direct package dependencies are listed in [`../requirements-r.txt`](../requirements-r.txt).

## Clean-run procedure

1. Open Google Colab.
2. Upload `notebooks/minimum_wage_youth_labour_market_analysis.ipynb`.
3. Select an R runtime.
4. If another version has run in the session, choose **Runtime → Disconnect and delete runtime**, then reconnect.
5. Choose **Runtime → Run all**.
6. Allow package installation, downloads, model estimation, and bootstrap inference to finish.
7. Confirm the final output reports:

```text
FINAL NOTEBOOK AUDIT PASSED: 13 of 13 checks passed.
```

The notebook installs missing packages itself. `scripts/setup_packages.R` provides the same package setup as a standalone helper.

## Expected panel dimensions

| Object | Expected dimensions |
|---|---|
| Youth/prime-age analytical panel | 4,800 rows; 10 provinces; 240 months; 2 groups |
| Youth-minus-prime-age gap panel | 2,400 rows; 10 provinces; 240 months |
| SQL annual group summary | 40 rows |

The analytical and gap panels should contain no duplicate keys. The SQL lag output should contain 10, 30, and 60 boundary missing values for the 1-, 3-, and 6-month lags, respectively—one boundary sequence per province.

## Expected outputs

The notebook writes generated files under `/content/minimum_wage_youth_project`. Large checkpoints and R objects should remain outside Git. The repository includes only presentation-ready aggregate outputs:

- three PNG figures;
- five outcome-specific robustness tables;
- one combined robustness summary;
- preliminary fixed-effects output;
- Webb wild-cluster-bootstrap results; and
- an SQL-generated annual summary.

See [`../figures/README.md`](../figures/README.md) and [`../tables/README.md`](../tables/README.md).

## Package installation

Linux source compilation can be slow in Colab. The validated setup uses the Posit Public Package Manager's Linux binaries for DuckDB and the package author's R-universe repository for `fwildclusterboot`.

Run the standalone helper if needed:

```r
source("scripts/setup_packages.R")
```

Do not use `type = "binary"` with Colab's Linux R runtime. The helper selects the appropriate Linux binary repository directly.

## Automated smoke check

The GitHub Actions workflow runs:

```text
python scripts/validate_notebook.py
```

This check validates the committed artifact; it does not re-download 20 years of data or rerun the 9,999-replication bootstrap. A full clean Colab run remains the authoritative end-to-end test.

## Troubleshooting

### DuckDB takes a long time to install

Use the Posit Linux repository logic in `scripts/setup_packages.R`. Compiling DuckDB from source can take up to an hour.

### `fwildclusterboot` is unavailable

Confirm the repository is spelled exactly:

```text
https://s3alfisc.r-universe.dev
```

### A source download fails

Retry in a fresh runtime. If the failure persists, verify the official source page in [`DATA_SOURCES.md`](DATA_SOURCES.md).

### The final audit fails

Review the named failed check. Do not change model specifications or results merely to satisfy the audit. Diagnose whether the failure concerns a missing object, unexpected panel dimension, duplicate key, missing value, SQL validation, or missing file.

## External-data caveat

Future runs may differ if an official provider revises a file, changes a schema, or removes a URL. Package updates and Colab runtime changes can also affect execution.
