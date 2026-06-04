
#' Validate that an object is a data frame
#'
#' Throws an informative error if `x` is not a data frame. Designed for use
#' inside other functions to validate their arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_data_frame <- function(x, allow_null = FALSE, ..., arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  # checks for data frame, stolen from the tidyr package
  if (!is.data.frame(x)) {
    validation_abort("{.arg {arg}} must be a data frame, not {.obj_type_friendly {x}}.", ..., call = call)
  }
}

#' Validate that an object is numeric
#'
#' Throws an informative error if `x` is not numeric, is not of the expected
#' length, or contains values outside the specified range. Designed for use
#' inside other functions to validate their arguments.
#'
#' @inheritParams validatr_params
#' @param min Minimum allowed value. If `NULL` (default), no lower bound is
#'   enforced.
#' @param max Maximum allowed value. If `NULL` (default), no upper bound is
#'   enforced.
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_numeric <- function(x, n = NULL, min = NULL, max = NULL,
                             allow_null = FALSE, ..., arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  if (!is.numeric(x)) {
    validation_abort("{.arg {arg}} must be a numeric, not {class(x)}.", ..., call = call)
  }
  if (!is.null(n)) {
    if (length(x) != n) {
      validation_abort("{.arg {arg}} must be a numeric of length {.val {n}}, not {.val {length(x)}}.", ..., call = call)
    }
  }
  if (!is.null(min)) {
    if (any(x < min)) {
      if (!is.null(n) && n > 1) {
        validation_abort("All values of {.arg {arg}} must be no less than {min}.", ..., call = call)
      } else {
        validation_abort("{.arg {arg}} must be no less than {.val {min}}.", ..., call = call)
      }
    }
  }
  if (!is.null(max)) {
    if (any(x > max)) {
      if (!is.null(n) && n > 1) {
        validation_abort("All values of {.arg {arg}} must be no greater than than {max}.", ..., call = call)
      } else {
        validation_abort("{.arg {arg}} must be no greater than than {.val {max}}.", ..., call = call)
      }
    }
  }
}

#' Validate that an object is a character vector
#'
#' Throws an informative error if `x` is not a character vector or is not of
#' the expected length. Designed for use inside other functions to validate
#' their arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_character <- function(x, n = NULL, allow_null = FALSE,
                               ..., arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  if (!is.character(x)) {
    validation_abort("{.arg {arg}} must be a character, not {.obj_type_friendly {x}}.", ..., call = call)
  }
  if(!is.null(n)){
    if(length(x) != n){
      validation_abort("{.arg {arg}} must be a character of length {.val {n}}, not {.val {length(x)}}.", ..., call = call)
    }
  }
}

#' Validate that an object is a single logical value
#'
#' Throws an informative error if `x` is not a logical vector of length 1
#' (i.e., a scalar `TRUE` or `FALSE`). Designed for use inside other functions
#' to validate flag arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects.
#' @export
validate_flag <- function(x, ..., arg = rlang::caller_arg(x), call = rlang::caller_env()){
  if (!is.logical(x) | length(x) != 1) {
    validation_abort("{.arg {arg}} must be a logical of length {.val 1}.", ..., call = call)
  }
}


#' Validate that an object is a whole-number numeric vector
#'
#' Throws an informative error if `x` is not numeric, is not of the expected
#' length, or contains non-integer values. Note that this checks for whole
#' numbers rather than requiring the `integer` storage type, so `2` passes
#' but `2.5` does not. Designed for use inside other functions to validate
#' their arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_integer <- function(x, n = NULL, allow_null = FALSE,
                             ..., arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  validate_numeric(x, n, arg = arg, call = call, ...)

  if (any(x %% 1 != 0)) {
    if (!is.null(n) && n > 1) {
      validation_abort("{.arg {arg}} must contain only whole numbers.", ..., call = call)
    } else {
      validation_abort("{.arg {arg}} must be a whole number.", ..., call = call)
    }
  }
}
