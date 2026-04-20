#' Render a report using a template and litedown
#'
#' @export
render_report <- function(path) {
  if (!requireNamespace("litedown", quietly = TRUE)) {
    stop("Package 'litedown' is required.", call. = FALSE)
  }

  if (!is.character(path) || length(path) != 1L || !nzchar(path)) {
    stop("`path` must be a non-empty character scalar.", call. = FALSE)
  }

  template <- system.file(
    "report",
    "template.Rmd",
    package = "litedown.nested.fuse"
  )
  if (template == "") {
    stop("Report template not found.", call. = FALSE)
  }

  litedown::fuse(
    input = template,
    output = path,
    envir = new.env(parent = baseenv()),
    quiet = TRUE
  )

  invisible(path)
}
