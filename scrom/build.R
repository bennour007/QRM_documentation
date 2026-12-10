#!/usr/bin/env Rscript
# =============================================================================
# scrom/build.R: turn chapter presentations into SCORM packages for Moodle.
#
#   Rscript scrom/build.R               # every chNN.qmd in scrom/
#   Rscript scrom/build.R ch01          # one chapter (or several: ch01 ch02)
#   Rscript scrom/build.R --check ch02  # only check the questions, no render
#
# For each chapter it
#   1. checks every self-check placeholder against questions/chNN.yml
#      (and that the ID exists in the question bank, chapters/chNN.qmd),
#   2. renders scrom/chNN.qmd with Quarto  -> scrom/_render/
#   3. packages the result as SCORM 1.2    -> scrom/dist/chNN_scorm.zip
#
# Needs the R packages quarto, here and yaml, and the `zip` command.
# =============================================================================

suppressPackageStartupMessages({
  library(here)
  library(yaml)
})

scrom_dir <- here::here("scrom")
bank_dir <- here::here("chapters")
render_dir <- file.path(scrom_dir, "_render")
dist_dir <- file.path(scrom_dir, "dist")

say <- function(...) cat(sprintf(...), "\n", sep = "")

# ---------------------------------------------------------------------------
# 1. Checks
# ---------------------------------------------------------------------------

front_matter <- function(qmd) {
  lines <- readLines(qmd, warn = FALSE, encoding = "UTF-8")
  marks <- which(trimws(lines) == "---")
  if (length(marks) < 2 || marks[1] != 1) return(list())
  yaml::yaml.load(paste(lines[(marks[1] + 1):(marks[2] - 1)], collapse = "\n"))
}

placeholder_ids <- function(qmd) {
  txt <- paste(readLines(qmd, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  m <- regmatches(txt, gregexpr('\\{[^}]*\\.selfcheck[^}]*qid="[^"]+"[^}]*\\}', txt))[[1]]
  sub('.*qid="([^"]+)".*', "\\1", m)
}

check_chapter <- function(ch) {
  qmd <- file.path(scrom_dir, paste0(ch, ".qmd"))
  ids <- placeholder_ids(qmd)
  errors <- character()
  warns <- character()

  if (!length(ids)) warns <- c(warns, "no self-check placeholders found")
  dup <- unique(ids[duplicated(ids)])
  if (length(dup)) warns <- c(warns, paste("used more than once:", paste(dup, collapse = ", ")))

  qfiles <- unique(file.path(scrom_dir, "questions", paste0("ch", substr(ids, 1, 2), ".yml")))
  questions <- list()
  for (f in qfiles) {
    if (!file.exists(f)) { errors <- c(errors, paste("missing question file", basename(f))); next }
    questions <- c(questions, yaml::read_yaml(f))
  }

  bank_files <- unique(file.path(bank_dir, paste0("ch", substr(ids, 1, 2), ".qmd")))
  bank_txt <- paste(unlist(lapply(bank_files[file.exists(bank_files)], readLines, warn = FALSE)),
                    collapse = "\n")

  for (id in ids) {
    q <- questions[[id]]
    if (is.null(q)) { errors <- c(errors, sprintf("%s: not in questions/ch%s.yml", id, substr(id, 1, 2))); next }
    if (!grepl(paste0("### ", gsub(".", "\\.", id, fixed = TRUE), ":"), bank_txt))
      warns <- c(warns, sprintf("%s: not found in the question bank (chapters/)", id))
    type <- if (is.null(q$type)) "sc" else tolower(q$type)
    if (is.null(q$question)) errors <- c(errors, sprintf("%s: no 'question'", id))
    if (is.null(q$feedback)) warns <- c(warns, sprintf("%s: no 'feedback'", id))
    if (is.null(q$title)) warns <- c(warns, sprintf("%s: no 'title' (used on the results slide)", id))
    if (type %in% c("sc", "mc")) {
      n_opt <- length(q$options)
      n_ok <- sum(vapply(q$options, function(o) isTRUE(o$correct), logical(1)))
      if (n_opt < 2) errors <- c(errors, sprintf("%s: fewer than 2 options", id))
      if (type == "sc" && n_ok != 1) errors <- c(errors, sprintf("%s: single choice needs exactly 1 correct option (has %d)", id, n_ok))
      if (type == "mc" && n_ok < 1) errors <- c(errors, sprintf("%s: multiple choice needs at least 1 correct option", id))
    } else if (type == "num") {
      if (is.null(q$answer) || is.na(suppressWarnings(as.numeric(q$answer))))
        errors <- c(errors, sprintf("%s: numeric question needs a numeric 'answer'", id))
    } else {
      errors <- c(errors, sprintf("%s: unknown type '%s' (sc, mc or num)", id, type))
    }
  }

  for (w in warns) say("   ! %s", w)
  for (e in errors) say("   x %s", e)
  list(ok = !length(errors), n = length(ids))
}

# ---------------------------------------------------------------------------
# 2. Render
# ---------------------------------------------------------------------------

render_chapter <- function(ch) {
  quarto::quarto_render(input = file.path(scrom_dir, paste0(ch, ".qmd")), quiet = TRUE)
  html <- file.path(render_dir, paste0(ch, ".html"))
  if (!file.exists(html)) stop("render did not produce ", html)
  html
}

# ---------------------------------------------------------------------------
# 3. Package (SCORM 1.2)
# ---------------------------------------------------------------------------

xml_escape <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub('"', "&quot;", x, fixed = TRUE)
}

write_manifest <- function(stage, ch, title, files) {
  id <- toupper(ch)
  file_lines <- paste0('        <file href="', xml_escape(files), '"/>', collapse = "\n")
  xml <- c(
    '<?xml version="1.0" encoding="UTF-8"?>',
    sprintf('<manifest identifier="QRM_%s" version="1.0"', id),
    '  xmlns="http://www.imsproject.org/xsd/imscp_rootv1p1p2"',
    '  xmlns:adlcp="http://www.adlnet.org/xsd/adlcp_rootv1p2"',
    '  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"',
    '  xsi:schemaLocation="http://www.imsproject.org/xsd/imscp_rootv1p1p2 imscp_rootv1p1p2.xsd http://www.imsglobal.org/xsd/imsmd_rootv1p2p1 imsmd_rootv1p2p1.xsd http://www.adlnet.org/xsd/adlcp_rootv1p2 adlcp_rootv1p2.xsd">',
    '  <metadata>',
    '    <schema>ADL SCORM</schema>',
    '    <schemaversion>1.2</schemaversion>',
    '  </metadata>',
    sprintf('  <organizations default="ORG_%s">', id),
    sprintf('    <organization identifier="ORG_%s">', id),
    sprintf('      <title>%s</title>', xml_escape(title)),
    sprintf('      <item identifier="ITEM_%s" identifierref="RES_%s" isvisible="true">', id, id),
    sprintf('        <title>%s</title>', xml_escape(title)),
    '      </item>',
    '    </organization>',
    '  </organizations>',
    '  <resources>',
    sprintf('    <resource identifier="RES_%s" type="webcontent" adlcp:scormtype="sco" href="%s.html">', id, ch),
    file_lines,
    '    </resource>',
    '  </resources>',
    '</manifest>'
  )
  writeLines(xml, file.path(stage, "imsmanifest.xml"), useBytes = TRUE)
}

package_chapter <- function(ch, title) {
  stage <- file.path(tempdir(), paste0(ch, "_scorm"))
  unlink(stage, recursive = TRUE)
  dir.create(stage, recursive = TRUE)

  # everything in _render except the other chapters' pages
  entries <- list.files(render_dir, all.files = FALSE, no.. = TRUE)
  other_page <- grepl("\\.html$", entries) & entries != paste0(ch, ".html")
  other_libs <- grepl("_files$", entries) & entries != paste0(ch, "_files")
  keep <- entries[!other_page & !other_libs]
  file.copy(file.path(render_dir, keep), stage, recursive = TRUE)

  old <- setwd(stage)
  on.exit(setwd(old), add = TRUE)
  files <- list.files(".", recursive = TRUE, all.files = FALSE)
  write_manifest(stage, ch, title, files)

  dir.create(dist_dir, showWarnings = FALSE)
  zipfile <- file.path(dist_dir, paste0(ch, "_scorm.zip"))
  unlink(zipfile)
  status <- utils::zip(zipfile, files = c("imsmanifest.xml", files), flags = "-9Xq")
  if (status != 0 || !file.exists(zipfile)) stop("zip failed for ", ch)
  zipfile
}

# ---------------------------------------------------------------------------
# main
# ---------------------------------------------------------------------------

args <- commandArgs(trailingOnly = TRUE)
check_only <- "--check" %in% args
chapters <- sub("\\.qmd$", "", setdiff(args, "--check"))
if (!length(chapters)) {
  chapters <- sub("\\.qmd$", "", list.files(scrom_dir, pattern = "^ch[0-9]+\\.qmd$"))
}

failed <- character()
for (ch in chapters) {
  qmd <- file.path(scrom_dir, paste0(ch, ".qmd"))
  if (!file.exists(qmd)) { say("x %s: %s not found", ch, qmd); failed <- c(failed, ch); next }
  title <- front_matter(qmd)$title
  if (is.null(title)) title <- ch
  say("== %s: %s", ch, title)

  chk <- check_chapter(ch)
  say("   %d self-check question(s)%s", chk$n, if (chk$ok) "" else ", with errors")
  if (!chk$ok) { failed <- c(failed, ch); next }
  if (check_only) next

  html <- render_chapter(ch)
  say("   rendered  %s", sub(paste0(here::here(), "/"), "", html, fixed = TRUE))
  zipfile <- package_chapter(ch, title)
  say("   packaged  %s (%.1f MB)", sub(paste0(here::here(), "/"), "", zipfile, fixed = TRUE),
      file.size(zipfile) / 1024^2)
}

if (length(failed)) {
  say("\nFailed: %s", paste(failed, collapse = ", "))
  quit(status = 1)
}
say("\nDone.")
