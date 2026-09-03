# Install the R packages required by the project.

options(
  HTTPUserAgent = sprintf(
    "R/%s R (%s)",
    getRversion(),
    paste(
      getRversion(),
      R.version["platform"],
      R.version["arch"],
      R.version["os"]
    )
  )
)

posit_linux_repo <- sprintf(
  paste0(
    "https://p3m.dev/cran/latest/bin/linux/",
    "manylinux_2_28-%s/%s"
  ),
  R.version["arch"],
  substr(getRversion(), 1, 3)
)

cran_packages <- c(
  "DBI",
  "data.table",
  "dplyr",
  "dqrng",
  "fixest",
  "ggplot2",
  "lubridate",
  "readr",
  "readxl"
)

missing_cran_packages <- cran_packages[
  !vapply(
    cran_packages,
    requireNamespace,
    logical(1),
    quietly = TRUE
  )
]

if (length(missing_cran_packages) > 0) {
  install.packages(
    missing_cran_packages,
    repos = c(
      Posit = posit_linux_repo,
      CRAN = "https://cloud.r-project.org"
    ),
    dependencies = NA
  )
}

if (!requireNamespace("duckdb", quietly = TRUE)) {
  install.packages(
    "duckdb",
    repos = posit_linux_repo,
    dependencies = FALSE
  )
}

if (!requireNamespace("fwildclusterboot", quietly = TRUE)) {
  install.packages(
    "fwildclusterboot",
    repos = c(
      "https://s3alfisc.r-universe.dev",
      posit_linux_repo,
      "https://cloud.r-project.org"
    ),
    dependencies = NA
  )
}

required_packages <- c(
  cran_packages,
  "duckdb",
  "fwildclusterboot"
)

installation_check <- data.frame(
  package = required_packages,
  installed = vapply(
    required_packages,
    requireNamespace,
    logical(1),
    quietly = TRUE
  ),
  version = vapply(
    required_packages,
    function(package_name) {
      if (requireNamespace(package_name, quietly = TRUE)) {
        as.character(packageVersion(package_name))
      } else {
        NA_character_
      }
    },
    character(1)
  ),
  stringsAsFactors = FALSE
)

print(installation_check, row.names = FALSE)

if (!all(installation_check$installed)) {
  stop(
    paste(
      "Package setup failed for:",
      paste(
        installation_check$package[
          !installation_check$installed
        ],
        collapse = ", "
      )
    )
  )
}

message("R package setup completed successfully.")
