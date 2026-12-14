(local code (require :code))
(local input-ppm (. arg 1))
(local output-pgm (. arg 2))
(local out-width (tonumber (. arg 3)))
(local out-height (tonumber (. arg 4)))

(local reader (assert (io.open input-ppm "rb")))
(local raw-bytes (reader:read "*a"))
(reader:close)

(local summary (code.process-ppm raw-bytes out-width out-height))
(local writer (assert (io.open output-pgm "wb")))
(writer:write (string.format "P5\n%d %d\n255\n" out-width out-height))
(writer:write summary.pixels)
(writer:close)

(print (string.format "dimensions %dx%d min %d max %d mean %.4f sum %d"
                      out-width
                      out-height
                      summary.minimum-pixel
                      summary.maximum-pixel
                      summary.mean-pixel
                      summary.pixel-sum))
