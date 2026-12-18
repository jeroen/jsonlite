asjson_numeric_fun <- function(x, digits = 5, use_signif = is(digits, "AsIs"), na = c("string", "null", "NA"), auto_unbox = FALSE, collapse = TRUE, keep_vec_names = FALSE, indent = NA_integer_, always_decimal = FALSE, ...) {
  # shiny legacy exception
  if (isTRUE(keep_vec_names) && length(names(x))) {
    return(asJSON(as.list(x), digits = digits, use_signif = use_signif, na = na, auto_unbox = TRUE, collapse = collapse, indent = indent, always_decimal = always_decimal, ...))
  }

  na <- match.arg(na)
  na_as_string <- switch(na, "string" = TRUE, "null" = FALSE, "NA" = NA, stop("invalid na_as_string"))

  # old R implementation
  # tmp <- num_to_char_R(x, digits, na_as_string);

  # fast C implementation
  tmp <- if (is(x, "integer64")) {
    integer64_to_char(x, na_as_string)
  } else {
    num_to_char(x, digits, na_as_string, use_signif, always_decimal)
  }

  if (isTRUE(auto_unbox) && length(tmp) == 1) {
    return(tmp)
  }

  if (collapse) {
    collapse(tmp, indent = indent)
  } else {
    tmp
  }
}

setMethod("asJSON", "numeric", asjson_numeric_fun)
# The force fallback looks up a method for the exact unclassed type.
setMethod("asJSON", "integer", asjson_numeric_fun)
# This is for the bit64 package
setMethod("asJSON", "integer64", asjson_numeric_fun)
