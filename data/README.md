# Data

Raw and intermediate datasets are not stored in this repository.

The analysis uses public data obtained from:

1. Statistics Canada Labour Force Survey Public Use Microdata Files
2. Employment and Social Development Canada historical provincial minimum-wage data
3. Statistics Canada monthly provincial Consumer Price Index data

The notebook downloads and processes the required files during execution.

## Why Raw Data Are Excluded

Raw LFS files cover many monthly releases and are too large and unnecessary to duplicate in the repository. Generated archives, R objects, checkpoints, and intermediate datasets are also excluded.

This approach keeps the repository manageable, directs users to authoritative sources, reduces the risk of committing stale data, and keeps the Git history focused on code and documentation.

## Expected Local Structure

During execution, the notebook creates folders similar to:

```text
data/
├── raw/
├── interim/
└── processed/
```

These directories are ignored by Git. Selected aggregated tables suitable for presentation may be copied into the repository-level `tables/` folder after a successful reproducibility run.

## Reproducing the Data

Follow the instructions in [`docs/REPRODUCIBILITY.md`](../docs/REPRODUCIBILITY.md).

Users are responsible for reviewing and complying with the terms, licences, and documentation provided by each source organization.
