context("Checking: dat.mcclish1992")

library(digest)

test_that("md5 hash matches for the data", {
   expect_match(digest(metadat::dat.mcclish1992, algo="md5"), "0728dd1a1cc0d869fb8068d9172ea77c")
})
