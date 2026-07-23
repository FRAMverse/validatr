#' Custom wrapper for `cli::cli_abort()`, which passes the package class to the error.
#'
#' Adds "validatr_error" to the cli_abort class vector.
#'
#' @param message Error message, handled the same as cli::cli_abort `message` argument
#' @param internal_error Is this errror likely reflecting a problem with the R package (TRUE) or a user input error (FALSE)? If TRUE, message will include suggestion to file an issue on github. Logical, defaults to FALSE.
#' @param class Additional error classes to add. Character vector. Defaults to NULL
#' @param call calling function, used to label the function that errored.
#' @param .envir execution environment, used to populate info in error messages.
#' @param ... arguments passed to cli::cli_abort
validation_abort <- function(message,
                       # arg = rlang::caller_arg(x),
                       internal_error = FALSE,
                       class = NULL,
                       call = rlang::caller_env(),
                       .envir = parent.frame(),
                       ...){
  if(internal_error){
    message = c(message, i = "Unexpected error? File an issue at https://github.com/FRAMverse/validatr/issues, or the issues of the package of the calling function.")
  }
  cli::cli_abort(
    message = message,
    class = c(class, "validatr_error"),
    call = call,
    .envir = .envir,
    ...
  )
}
