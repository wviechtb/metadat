context("Checking: dat.valstad2017")

library(digest)

test_that("md5 hash matches for the data", {
   expect_match(digest(metadat::dat.valstad2017, algo="md5"), "b3642bd12f377cdd84d8ba7985bfef4b")
})
