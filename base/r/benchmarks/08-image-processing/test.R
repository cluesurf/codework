script_dir <- function() {
  cmd_args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", cmd_args, value = TRUE)
  if (length(file_arg) > 0L) {
    dirname(normalizePath(sub("^--file=", "", file_arg[1L])))
  } else {
    "."
  }
}

source(file.path(script_dir(), "code.R"))

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 4L) {
    stop("Usage: test.R <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
  }

  input_path <- args[1L]
  output_path <- args[2L]
  out_w <- as.integer(args[3L])
  out_h <- as.integer(args[4L])

  file_size <- file.info(input_path)$size
  raw_bytes <- readBin(input_path, what = "raw", n = file_size)
  res <- process_image(raw_bytes, out_w, out_h)

  out_con <- file(output_path, "wb")
  writeBin(charToRaw(sprintf("P5\n%d %d\n255\n", out_w, out_h)), out_con)
  writeBin(res$pixels, out_con)
  close(out_con)

  cat(sprintf(
    "dimensions %dx%d min %d max %d mean %.4f sum %.0f\n",
    out_w,
    out_h,
    res$min,
    res$max,
    res$mean,
    res$sum
  ))
}

main()
