
<!-- README.md is generated from README.Rmd. Please edit that file -->

# validatr

<!-- badges: start -->

<!-- badges: end -->

The goal of validatr is to contain validation functions re-used across
FRAMverse packages. This is intended for internal use only.

## Installation

You can install the development version of validatr from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("FRAMverse/validatr")
```

## Dev notes:

I am not intending for this to store validation functions that are
*only* needed for a single, specific package. For example, there are a
suite of validation functions for working with FRAM databases (e.g.,
confirm an input is a fram database, confirm that a stock id input is
present in the FRAM database). Those will not be included in this
package, as any functions that work with FRAM databases will either be
in `framrsquared` or will be using `framrsquared` functions that will do
the validation (e.g., functions in the `framqaqc` package).Similarly,
there are some custom validation functions in the `VizSeasonalGams`
package that are package-specific and will not be added here.
