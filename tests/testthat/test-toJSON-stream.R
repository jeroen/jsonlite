test_that("stream_out returns NULL invisibly", {
  con <- rawConnection(raw(), "wb")
  on.exit(close(con))
  for (pagesize in c(1, 2, 500)) {
    out <- withVisible(stream_out(cars[1:5, ], con, pagesize = pagesize, verbose = FALSE))
    expect_null(out$value)
    expect_false(out$visible)
  }
})
