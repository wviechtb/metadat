context("Checking: dat.bornmann2007")

library(digest)

test_that("md5 hash matches for the data", {
   expect_match(digest(metadat::dat.bornmann2007, algo="md5"), "44f5388b45d090a31e6334da887f3f8d")
})
