#' Shared parameter documentation for validation functions
#'
#' @param x Object to validate.
#' @param arg The name of the argument being validated, used in the error
#'   message. Defaults to the name of the argument in the calling function.
#' @param call The environment from which the error is thrown, used to improve
#'   error context. Defaults to the calling environment.
#' @param allow_null If `TRUE`, a `NULL` value for `x` is silently accepted.
#' @param n Expected length of `x`. If `NULL` (default), length is not checked.
#' @param ... Additional arguments passed to [cli::cli_abort()].
#' @keywords internal
#' @name validatr_params
NULL
