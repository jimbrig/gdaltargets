
#  ------------------------------------------------------------------------
#
# Title : gdaltargets Package Initialization Script
#    By : Jimmy Briggs
#  Date : 2026-05-28
#
#  ------------------------------------------------------------------------

# libraries ---------------------------------------------------------------

require(devtools)
require(usethis)
require(roxygen2)
require(testthat)
require(rmarkdown)
require(knitr)
require(attachment)
require(pak)
require(purrr)
require(lifecycle)
require(rlang)
require(cli)
require(pkgload)
require(pkgbuild)
require(rcmdcheck)
require(fs)
require(targets)
require(tarchetypes)
require(withr)
require(this.path)

# create ----------------------------------------------------------------------------------------------------------

if (FALSE) {
  usethis::create_package(getwd())
  usethis::use_namespace()
  usethis::use_roxygen_md()
  usethis::use_readme_md()
  usethis::use_package_doc()
}

# dev -------------------------------------------------------------------------------------------------------------

if (FALSE) {
  usethis::use_build_ignore("gdaltargets.code-workspace")
  usethis::use_directory("dev", ignore = TRUE)
  fs::file_create("dev/README.md")
  c("R", "scripts", "check", "docs", "scratch") |>
    purrr::walk(~ fs::dir_create(file.path("dev", .x), recurse = TRUE))
  attachment::att_amend_desc()
  fs::file_create("AGENTS.md")
  usethis::use_build_ignore("AGENTS.md")
  fs::file_create("CHANGELOG.md")
  usethis::use_build_ignore("CHANGELOG.md")
  usethis::use_directory(".cursor", ignore = TRUE)
  fs::file_create(".cursor/mcp.json")
  fs::file_create(".cursor/mcp.env")
  usethis::use_git_ignore(c("mcp.env"), ".cursor")
}

# git/github ------------------------------------------------------------------------------------------------------

if (FALSE) {
  usethis::use_git()
  usethis::use_github()
}

# inst ------------------------------------------------------------------------------------------------------------

if (FALSE) {
  c("inst/extdata", "inst/config")
}

