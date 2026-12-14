parse_p6_header <- function(raw_bytes) {
  ints <- as.integer(raw_bytes)
  total <- length(ints)
  i <- 1L
  tokens <- character(0)

  while (length(tokens) < 4L && i <= total) {
    while (i <= total && (ints[i] == 32L || ints[i] == 9L || ints[i] == 10L || ints[i] == 13L)) {
      i <- i + 1L
    }
    if (i <= total && ints[i] == 35L) {
      while (i <= total && ints[i] != 10L) {
        i <- i + 1L
      }
      next
    }
    start <- i
    while (i <= total && ints[i] != 32L && ints[i] != 9L && ints[i] != 10L && ints[i] != 13L && ints[i] != 35L) {
      i <- i + 1L
    }
    if (i > start) {
      tokens <- c(tokens, rawToChar(raw_bytes[seq.int(start, i - 1L)]))
    }
  }

  if (length(tokens) < 4L || tokens[1L] != "P6" || as.integer(tokens[4L]) != 255L) {
    stop("Expected binary P6 PPM with maxval 255")
  }

  list(
    width = as.integer(tokens[2L]),
    height = as.integer(tokens[3L]),
    data_offset = i + 1L
  )
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 4L) {
    stop("Usage: main.R <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
  }

  input_path <- args[1L]
  output_path <- args[2L]
  out_w <- as.integer(args[3L])
  out_h <- as.integer(args[4L])

  file_size <- file.info(input_path)$size
  raw_bytes <- readBin(input_path, what = "raw", n = file_size)
  header <- parse_p6_header(raw_bytes)
  in_w <- header$width
  in_h <- header$height
  offset <- header$data_offset

  payload_len <- in_w * in_h * 3L
  rgb <- as.numeric(raw_bytes[seq.int(offset, offset + payload_len - 1L)])
  r <- rgb[seq.int(1L, payload_len, by = 3L)]
  g <- rgb[seq.int(2L, payload_len, by = 3L)]
  b <- rgb[seq.int(3L, payload_len, by = 3L)]

  gray <- matrix(0.299 * r + 0.587 * g + 0.114 * b, nrow = in_h, ncol = in_w, byrow = TRUE)

  dx <- seq.int(0L, out_w - 1L)
  sx <- if (out_w > 1L) dx * (in_w - 1L) / (out_w - 1L) else rep(0.0, out_w)
  x0 <- floor(sx)
  x1 <- pmin(x0 + 1, in_w - 1L)
  fx <- sx - x0
  x0_idx <- as.integer(x0) + 1L
  x1_idx <- as.integer(x1) + 1L

  dy <- seq.int(0L, out_h - 1L)
  sy <- if (out_h > 1L) dy * (in_h - 1L) / (out_h - 1L) else rep(0.0, out_h)
  y0 <- floor(sy)
  y1 <- pmin(y0 + 1, in_h - 1L)
  fy <- sy - y0
  y0_idx <- as.integer(y0) + 1L
  y1_idx <- as.integer(y1) + 1L

  v00 <- gray[y0_idx, x0_idx, drop = FALSE]
  v10 <- gray[y0_idx, x1_idx, drop = FALSE]
  v01 <- gray[y1_idx, x0_idx, drop = FALSE]
  v11 <- gray[y1_idx, x1_idx, drop = FALSE]

  fx_mat <- rep(fx, each = out_h)
  one_m_fx_mat <- 1.0 - fx_mat
  one_m_fy <- 1.0 - fy

  resized <-
    one_m_fx_mat * one_m_fy * v00 +
    fx_mat * one_m_fy * v10 +
    one_m_fx_mat * fy * v01 +
    fx_mat * fy * v11

  xm2 <- pmax(1L, pmin(out_w, seq_len(out_w) - 2L))
  xm1 <- pmax(1L, pmin(out_w, seq_len(out_w) - 1L))
  xc <- seq_len(out_w)
  xp1 <- pmax(1L, pmin(out_w, seq_len(out_w) + 1L))
  xp2 <- pmax(1L, pmin(out_w, seq_len(out_w) + 2L))

  horiz <-
    resized[, xm2, drop = FALSE] +
    4.0 * resized[, xm1, drop = FALSE] +
    6.0 * resized[, xc, drop = FALSE] +
    4.0 * resized[, xp1, drop = FALSE] +
    resized[, xp2, drop = FALSE]

  ym2 <- pmax(1L, pmin(out_h, seq_len(out_h) - 2L))
  ym1 <- pmax(1L, pmin(out_h, seq_len(out_h) - 1L))
  yc <- seq_len(out_h)
  yp1 <- pmax(1L, pmin(out_h, seq_len(out_h) + 1L))
  yp2 <- pmax(1L, pmin(out_h, seq_len(out_h) + 2L))

  blurred <- (
    horiz[ym2, , drop = FALSE] +
    4.0 * horiz[ym1, , drop = FALSE] +
    6.0 * horiz[yc, , drop = FALSE] +
    4.0 * horiz[yp1, , drop = FALSE] +
    horiz[yp2, , drop = FALSE]
  ) / 256.0

  tl <- blurred[ym1, xm1, drop = FALSE]
  tc <- blurred[ym1, xc, drop = FALSE]
  tr <- blurred[ym1, xp1, drop = FALSE]
  ml <- blurred[yc, xm1, drop = FALSE]
  mr <- blurred[yc, xp1, drop = FALSE]
  bl <- blurred[yp1, xm1, drop = FALSE]
  bc <- blurred[yp1, xc, drop = FALSE]
  br <- blurred[yp1, xp1, drop = FALSE]

  gx <- -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
  gy <- -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
  edges <- sqrt(gx * gx + gy * gy)

  min_v <- min(edges)
  max_v <- max(edges)
  span <- max_v - min_v

  row_major_edges <- as.vector(t(edges))
  if (span < 1e-12) {
    pixels_int <- rep(0L, out_w * out_h)
  } else {
    scaled <- floor((row_major_edges - min_v) * 255.0 / span + 0.5)
    pixels_int <- as.integer(pmax(0, pmin(255, scaled)))
  }

  out_con <- file(output_path, "wb")
  writeBin(charToRaw(sprintf("P5\n%d %d\n255\n", out_w, out_h)), out_con)
  writeBin(as.raw(pixels_int), out_con)
  close(out_con)

  min_u8 <- min(pixels_int)
  max_u8 <- max(pixels_int)
  pixel_sum <- sum(as.numeric(pixels_int))
  mean_val <- pixel_sum / length(pixels_int)

  cat(sprintf(
    "dimensions %dx%d min %d max %d mean %.4f sum %.0f\n",
    out_w,
    out_h,
    min_u8,
    max_u8,
    mean_val,
    pixel_sum
  ))
}

main()
