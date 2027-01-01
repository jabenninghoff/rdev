test_that("inst/templates match rdev package locally", {
  skip_on_ci()
  skip_on_cran()
  skip_on_covr()
  withr::local_dir("../..")

  # README-analysis.Rmd
  # README-rdev.Rmd
  # Rprofile
  rpt <- readLines("inst/templates/Rprofile")
  rpt <- rpt[!grepl("suppressMessages(require(rdev))", rpt, fixed = TRUE)]
  rp <- readLines(".Rprofile")
  rp <- rp[!grepl('rdev.license.copyright = "John Benninghoff",', rp, fixed = TRUE)]
  expect_identical(rpt, rp)

  # TODO.md
  # _metadata.yml
  # _quarto.yml
  # analysis.qmd
  # changelog.qmd
  # dependabot.yml
  expect_identical(readLines("inst/templates/dependabot.yml"), readLines(".github/dependabot.yml"))

  # extra.css
  expect_identical(readLines("inst/templates/extra.css"), readLines("pkgdown/extra.css"))

  # gitattributes-analysis
  # gitattributes-rdev
  gia <- readLines("inst/templates/gitattributes-analysis")
  gir <- readLines("inst/templates/gitattributes-rdev")
  expect_identical(
    gia,
    append(
      gir,
      c("# detect RMarkdown in analysis packages", "*.Rmd linguist-detectable", ""),
      length(gir) - 1
    )
  )
  expect_identical(gir, readLines(".gitattributes", n = length(gir)))

  # index.qmd
  # lintr
  ln <- readLines("inst/templates/lintr")
  expect_identical(ln, readLines("tests/testthat/test-ci/lintr_test_config"))
  ln <- append(ln, c("exclusions: list(", "    \"tests/testthat/test-ci\"", "  )"))
  expect_identical(ln, readLines(".lintr"))

  # package.R
  pr <- readLines("inst/templates/package.R")
  expect_identical(pr, readLines("R/package.R", n = length(pr)))

  # pre-commit
  expect_identical(readLines("inst/templates/pre-commit"), readLines(".git/hooks/pre-commit"))

  # spelling.R
  expect_identical(readLines("inst/templates/spelling.R"), readLines("tests/spelling.R"))

  # test-spelling.R
  expect_identical(
    readLines("inst/templates/test-spelling.R"), readLines("tests/testthat/test-spelling.R")
  )
})
