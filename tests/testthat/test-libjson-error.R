# The character in the error context that the arrow points at
arrow_at <- function(txt) {
  lines <- strsplit(attr(validate(txt), "err"), "\n")[[1]]
  column <- regexpr("^", lines[3], fixed = TRUE)
  substr(lines[2], column, column)
}

test_that("the arrow in the error message points at the bad character", {
  expect_equal(arrow_at("[]}"), "}")
  expect_equal(arrow_at("}"), "}")
  expect_equal(arrow_at("[1,2,x]"), "x")
  expect_equal(arrow_at("[1,2}"), "}")
  expect_equal(arrow_at(paste0("[", strrep("1,", 30), "}")), "}")
  expect_equal(arrow_at(paste0("[1,,", strrep("1,", 30), "1]")), ",")
  expect_equal(arrow_at("[1,\n2]\n}"), "}")

  # here the parser already stops at the bad character
  expect_equal(arrow_at("[1,tru]"), "]")
  expect_equal(arrow_at("[1.x]"), "x")
  expect_equal(arrow_at('["a\\q"]'), "q")
  expect_equal(arrow_at('{"a":1 2}'), "2")
  expect_equal(arrow_at("[] /"), "/")
})
