(defn is-pnm-space? [b]
  (or (= b 32) (= b 9) (= b 10) (= b 13)))

(defn parse-p6-header [raw]
  (def len (length raw))
  (var i 0)
  (def tokens @[])
  (while (and (< (length tokens) 4) (< i len))
    (while (and (< i len) (is-pnm-space? (raw i)))
      (++ i))
    (if (and (< i len) (= (raw i) 35))
      (while (and (< i len) (not= (raw i) 10))
        (++ i))
      (do
        (def start i)
        (while (and (< i len) (not (is-pnm-space? (raw i))) (not= (raw i) 35))
          (++ i))
        (when (> i start)
          (array/push tokens (string/slice raw start i))))))
  (when (or (< (length tokens) 4) (not= (tokens 0) "P6"))
    (error "Invalid P6 header"))
  (def in-w (math/floor (scan-number (tokens 1))))
  (def in-h (math/floor (scan-number (tokens 2))))
  (def maxval (math/floor (scan-number (tokens 3))))
  (when (not= maxval 255)
    (error (string "Unsupported maxval " maxval)))
  {:width in-w :height in-h :offset (+ i 1)})

(defn clamp-int [v lo hi]
  (if (< v lo) lo (if (> v hi) hi v)))

(defn main [& args]
  (when (< (length args) 5)
    (eprint "Usage: janet main.janet <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
    (os/exit 1))
  (def input-path (args 1))
  (def output-path (args 2))
  (def out-w (math/floor (scan-number (args 3))))
  (def out-h (math/floor (scan-number (args 4))))

  (def raw (slurp input-path))
  (def hdr (parse-p6-header raw))
  (def in-w (hdr :width))
  (def in-h (hdr :height))
  (def offset (hdr :offset))
  (def in-count (* in-w in-h))

  (def gray (array/new-filled in-count 0.0))
  (for i 0 in-count
    (def p (+ offset (* i 3)))
    (put gray i (+ (* 0.299 (raw p)) (* 0.587 (raw (+ p 1))) (* 0.114 (raw (+ p 2))))))

  (def out-count (* out-w out-h))
  (def resized (array/new-filled out-count 0.0))
  (for dy 0 out-h
    (def sy (if (> out-h 1) (/ (* dy (- in-h 1)) (- out-h 1)) 0.0))
    (def y0 (math/floor sy))
    (def y1 (min (+ y0 1) (- in-h 1)))
    (def fy (- sy y0))
    (def fy1 (- 1.0 fy))
    (for dx 0 out-w
      (def sx (if (> out-w 1) (/ (* dx (- in-w 1)) (- out-w 1)) 0.0))
      (def x0 (math/floor sx))
      (def x1 (min (+ x0 1) (- in-w 1)))
      (def fx (- sx x0))
      (def fx1 (- 1.0 fx))
      (def v00 (gray (+ (* y0 in-w) x0)))
      (def v10 (gray (+ (* y0 in-w) x1)))
      (def v01 (gray (+ (* y1 in-w) x0)))
      (def v11 (gray (+ (* y1 in-w) x1)))
      (put resized (+ (* dy out-w) dx)
           (+ (* fx1 fy1 v00) (* fx fy1 v10) (* fx1 fy v01) (* fx fy v11)))))

  (def weights [1 4 6 4 1])
  (def blurred (array/new-filled out-count 0.0))
  (for y 0 out-h
    (for x 0 out-w
      (var acc 0.0)
      (for ky -2 3
        (def sy (clamp-int (+ y ky) 0 (- out-h 1)))
        (def wy (weights (+ ky 2)))
        (def srow (* sy out-w))
        (for kx -2 3
          (def sx (clamp-int (+ x kx) 0 (- out-w 1)))
          (+= acc (* (resized (+ srow sx)) wy (weights (+ kx 2))))))
      (put blurred (+ (* y out-w) x) (/ acc 256.0))))

  (def edges (array/new-filled out-count 0.0))
  (var min-v math/inf)
  (var max-v (- math/inf))
  (for y 0 out-h
    (def ym1 (* (clamp-int (- y 1) 0 (- out-h 1)) out-w))
    (def y0 (* y out-w))
    (def yp1 (* (clamp-int (+ y 1) 0 (- out-h 1)) out-w))
    (for x 0 out-w
      (def xm1 (clamp-int (- x 1) 0 (- out-w 1)))
      (def xp1 (clamp-int (+ x 1) 0 (- out-w 1)))
      (def p00 (blurred (+ ym1 xm1)))
      (def p10 (blurred (+ ym1 x)))
      (def p20 (blurred (+ ym1 xp1)))
      (def p01 (blurred (+ y0 xm1)))
      (def p21 (blurred (+ y0 xp1)))
      (def p02 (blurred (+ yp1 xm1)))
      (def p12 (blurred (+ yp1 x)))
      (def p22 (blurred (+ yp1 xp1)))
      (def gx (+ (- p20 p00) (* 2.0 (- p21 p01)) (- p22 p02)))
      (def gy (+ (- p02 p00) (* 2.0 (- p12 p10)) (- p22 p20)))
      (def mag (math/sqrt (+ (* gx gx) (* gy gy))))
      (put edges (+ y0 x) mag)
      (when (< mag min-v) (set min-v mag))
      (when (> mag max-v) (set max-v mag))))

  (def out-buf (buffer/new (+ 32 out-count)))
  (buffer/push out-buf (string/format "P5\n%.0f %.0f\n255\n" out-w out-h))
  (def span (- max-v min-v))
  (var min-u8 255)
  (var max-u8 0)
  (var pixel-sum 0)

  (if (< span 1e-12)
    (do
      (set min-u8 0)
      (set max-u8 0)
      (for _ 0 out-count
        (buffer/push-byte out-buf 0)))
    (for i 0 out-count
      (def scaled (math/floor (+ (/ (* (- (edges i) min-v) 255.0) span) 0.5)))
      (def byte (clamp-int scaled 0 255))
      (buffer/push-byte out-buf byte)
      (when (< byte min-u8) (set min-u8 byte))
      (when (> byte max-u8) (set max-u8 byte))
      (+= pixel-sum byte)))

  (spit output-path out-buf)
  (def mean (/ pixel-sum out-count))
  (print (string/format "dimensions %.0fx%.0f min %.0f max %.0f mean %.4f sum %.0f"
                        out-w out-h min-u8 max-u8 mean pixel-sum)))
