#' Validate that an object is an openxlsx2 workbook
#'
#' Throws an informative error if `x` is not a `wbWorkbook` object as created
#' by [openxlsx2::wb_workbook()]. Designed for use inside other functions to
#' validate their arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_wb <- function(x, allow_null = FALSE, ...,
                        arg = rlang::caller_arg(x), call = rlang::caller_env()){

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  if (! ("wbWorkbook" %in% class(x) )) {
    validation_abort("{.arg {x}} must be an openxlsx2 workbook(a `wbWorkbook` object), not {.obj_type_friendly {x}}", ..., call = call)
  }
}

#' Validate that a value is a legal Excel column label
#'
#' Throws an informative error if `x` is not a character vector of valid Excel
#' column labels (e.g., `"A"`, `"Z"`, `"AA"`, up to `"AFD"`). Designed for
#' use inside other functions to validate their arguments.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_excel_column <- function(x, n = NULL, allow_null = FALSE, ...,
                                  arg = rlang::caller_arg(x), call = rlang::caller_env()){

  if(!rlang::is_installed("tidyr")){
    cli::cli_alert_warning("validate_excel_column() depends on the `tidyr` package. Add `tidyr` package to your package dependencies for this function to work.")
  } else {

    if(allow_null && is.null(x)){ return(invisible(NULL)) }

    validate_character(x, n = n, arg = arg, call = call)
    possible_cols = tidyr::expand_grid(c("", LETTERS), c("",LETTERS), LETTERS) |>
      apply(MARGIN =1, FUN = function(x){paste(x, collapse = "")})

    if(! all (x %in% possible_cols)) {
      validation_abort("{.arg {x}} is not a legal excel column (allowed: {.val A} through {.val AFD}).", ..., call = call)
    }
  }
}

#' Validate that a value is a hex color code
#'
#' Throws an informative error if `x` is not a character vector of valid CSS
#' hex color codes. Accepts 3-digit (`#RGB`), 6-digit (`#RRGGBB`), and
#' 8-digit (`#RRGGBBAA`) formats.
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_hex_color <- function(x, n = NULL, allow_null = FALSE, ...,
                               arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  # Check if it's a character vector
  validate_character(x, n = n, arg = arg, call = call)

  # Check if each element is a valid hex color
  # Pattern allows for #RGB, #RRGGBB, #RRGGBBAA formats
  hex_pattern <- "^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})$"

  valid <- grepl(hex_pattern, x)

  if (!all(valid)) {
    invalid_indices <- which(!valid)
    invalid_values <- x[invalid_indices]
    validation_abort("{.arg {arg}} must be {n} hex color code(s) (e.g., \"FF0000\"). Invalid values {.val {invalid_values}} at positions {.val {invalid_indices}}.", ..., call = call)
  }
}

#' Validate that a value is a valid Excel cell address
#'
#' Throws an informative error if `x` is not a character vector of valid
#' single-cell Excel addresses in the format `<column><row>` (e.g., `"A1"`,
#' `"B10"`, `"AA100"`).
#'
#' @inheritParams validatr_params
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_cell_address <- function(x, n = NULL, allow_null = FALSE, ...,
                                  arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  validate_character(x, n = n, arg = arg, call = call)

  pattern <- "^[A-Z]+[0-9]+$"
  if (!all(grepl(pattern, x))) {
    validation_abort("Elements of {.arg {arg}} must be valid Excel cell addresses for a single cell (e.g., 'A1', 'B10', 'AA100').",
                    ..., call = call)
  }
}

#' Validate that a value is a valid Excel cell range
#'
#' Throws an informative error if `x` is not a character vector of valid Excel
#' cell ranges in the format `<cell>:<cell>` (e.g., `"A1:B10"`). Optionally,
#' single-cell addresses (e.g., `"D5"`) can also be accepted (default).
#'
#' @inheritParams validatr_params
#' @param single_cell_allowed If `TRUE` (default), single-cell addresses are
#'   accepted in addition to ranges.
#'
#' @return Called for its side effects. Returns `invisible(NULL)` when `x` is
#'   `NULL` and `allow_null = TRUE`.
#' @export
validate_cell_range <- function(x, n = NULL, single_cell_allowed = TRUE, allow_null = FALSE,
                                ..., arg = rlang::caller_arg(x), call = rlang::caller_env()) {

  if(allow_null && is.null(x)){ return(invisible(NULL)) }

  validate_character(x, n = n, arg = arg, call = call)

  pattern <- "^[A-Z]+[0-9]+:[A-Z]+[0-9]+$"
  if(single_cell_allowed){
    pattern = paste0(pattern, "|^[A-Z]+[0-9]+$")
  }
  if (!all(grepl(pattern, x))) {
    if(single_cell_allowed){
      validation_abort("Elements of {.arg {arg}} must be valid Excel cell ranges or cell address (e.g., 'D5', 'A1:B10', 'C5:AA100').",
                      ..., call = call)
    } else {
      validation_abort("Elements of {.arg {arg}} must be valid Excel cell ranges (e.g., 'A1:B10', 'C5:AA100'). Single cell addresses (e.g., 'D5') are not allowed.",
                      ..., call = call)
    }
  }
}

#' Validate that sheet names exist in an Excel file
#'
#' Throws an informative error if any of the sheet names in `sheet` are not
#' present in the Excel file at `filepath`. Uses [readxl::excel_sheets()] to
#' retrieve the available sheet names.
#'
#' @param sheet A character vector of sheet name(s) to validate.
#' @param filepath Path to the Excel file.
#' @inheritParams validatr_params
#'
#' @return Called for its side effects.
#' @export
validate_excel_sheet <- function(sheet, filepath, n = NULL, ..., arg = rlang::caller_arg(sheet), call = rlang::caller_env()) {
  if(!rlang::is_installed("readxl")){
    cli::cli_alert_warning("validate_excel_sheet() depends on the `readxl` package. Add `readxl` package to your package dependencies for this function to work.")
  } else {
    validate_character(x = sheet, n = n)
    all_sheets <- readxl::excel_sheets(filepath)
    missing_sheets = setdiff(sheet, all_sheets)
    if(length(missing_sheets)>0){
      validation_abort("{.arg {arg}} must contains sheets present in the excel file! {.val {missing_sheets}} not present in file. Available sheets: {.val {all_sheets}}.",
                      ..., call = call)
    }
  }
}
