(fn clamp-index [value maximum]
  (if (< value 0) 0
      (> value maximum) maximum
      value))

(fn process-ppm [raw-bytes out-width out-height]
  (local byte-length (length raw-bytes))
  (var offset 1)
  (local tokens [])
  (while (and (< (length tokens) 4) (<= offset byte-length))
    (local current (string.byte raw-bytes offset))
    (if (= current 35)
        (do
          (while (and (<= offset byte-length) (~= (string.byte raw-bytes offset) 10))
            (set offset (+ offset 1)))
          (set offset (+ offset 1)))
        (or (= current 32) (= current 9) (= current 10) (= current 13))
        (set offset (+ offset 1))
        (do
          (local start offset)
          (while (<= offset byte-length)
            (local ch (string.byte raw-bytes offset))
            (if (or (= ch 32) (= ch 9) (= ch 10) (= ch 13) (= ch 35))
                (lua "break")
                (set offset (+ offset 1))))
          (table.insert tokens (string.sub raw-bytes start (- offset 1))))))
  (when (<= offset byte-length)
    (set offset (+ offset 1)))

  (local in-width (tonumber (. tokens 2)))
  (local in-height (tonumber (. tokens 3)))
  (local gray [])
  (for [index 0 (- (* in-width in-height) 1)]
    (local base (+ offset (* index 3)))
    (local r (string.byte raw-bytes base))
    (local g (string.byte raw-bytes (+ base 1)))
    (local b (string.byte raw-bytes (+ base 2)))
    (tset gray (+ index 1) (+ (* 0.299 r) (* 0.587 g) (* 0.114 b))))

  (local resized [])
  (for [dy 0 (- out-height 1)]
    (local sy (if (> out-height 1) (/ (* dy (- in-height 1)) (- out-height 1)) 0.0))
    (local y0 (math.floor sy))
    (local y1 (clamp-index (+ y0 1) (- in-height 1)))
    (local fy (- sy y0))
    (for [dx 0 (- out-width 1)]
      (local sx (if (> out-width 1) (/ (* dx (- in-width 1)) (- out-width 1)) 0.0))
      (local x0 (math.floor sx))
      (local x1 (clamp-index (+ x0 1) (- in-width 1)))
      (local fx (- sx x0))
      (local top (+ (* (. gray (+ (* y0 in-width) x0 1)) (- 1.0 fx))
                    (* (. gray (+ (* y0 in-width) x1 1)) fx)))
      (local bottom (+ (* (. gray (+ (* y1 in-width) x0 1)) (- 1.0 fx))
                       (* (. gray (+ (* y1 in-width) x1 1)) fx)))
      (tset resized (+ (* dy out-width) dx 1) (+ (* top (- 1.0 fy)) (* bottom fy)))))

  (local weights [1.0 4.0 6.0 4.0 1.0])
  (local blurred [])
  (for [row 0 (- out-height 1)]
    (for [column 0 (- out-width 1)]
      (var total 0.0)
      (for [ky -2 2]
        (local sy (clamp-index (+ row ky) (- out-height 1)))
        (local wy (. weights (+ ky 3)))
        (for [kx -2 2]
          (local sx (clamp-index (+ column kx) (- out-width 1)))
          (set total (+ total (* (. resized (+ (* sy out-width) sx 1)) wy (. weights (+ kx 3)))))))
      (tset blurred (+ (* row out-width) column 1) (/ total 256.0))))

  (local magnitude [])
  (var min-mag 1e30)
  (var max-mag -1e30)
  (for [row 0 (- out-height 1)]
    (local y-up (clamp-index (- row 1) (- out-height 1)))
    (local y-down (clamp-index (+ row 1) (- out-height 1)))
    (for [column 0 (- out-width 1)]
      (local x-left (clamp-index (- column 1) (- out-width 1)))
      (local x-right (clamp-index (+ column 1) (- out-width 1)))
      (local gx (+ (- (. blurred (+ (* y-up out-width) x-left 1)))
                   (. blurred (+ (* y-up out-width) x-right 1))
                   (* -2.0 (. blurred (+ (* row out-width) x-left 1)))
                   (* 2.0 (. blurred (+ (* row out-width) x-right 1)))
                   (- (. blurred (+ (* y-down out-width) x-left 1)))
                   (. blurred (+ (* y-down out-width) x-right 1))))
      (local gy (+ (- (. blurred (+ (* y-up out-width) x-left 1)))
                   (* -2.0 (. blurred (+ (* y-up out-width) column 1)))
                   (- (. blurred (+ (* y-up out-width) x-right 1)))
                   (. blurred (+ (* y-down out-width) x-left 1))
                   (* 2.0 (. blurred (+ (* y-down out-width) column 1)))
                   (. blurred (+ (* y-down out-width) x-right 1))))
      (local mag (math.sqrt (+ (* gx gx) (* gy gy))))
      (tset magnitude (+ (* row out-width) column 1) mag)
      (when (< mag min-mag) (set min-mag mag))
      (when (> mag max-mag) (set max-mag mag))))

  (local chars [])
  (var min-pixel 255)
  (var max-pixel 0)
  (var pixel-sum 0)
  (local span (- max-mag min-mag))
  (for [index 1 (* out-width out-height)]
    (local pixel
      (if (< span 1e-12)
          0
          (clamp-index (math.floor (+ (/ (* (- (. magnitude index) min-mag) 255.0) span) 0.5)) 255)))
    (table.insert chars (string.char pixel))
    (when (< pixel min-pixel) (set min-pixel pixel))
    (when (> pixel max-pixel) (set max-pixel pixel))
    (set pixel-sum (+ pixel-sum pixel)))

  {:pixels (table.concat chars)
   :minimum-pixel min-pixel
   :maximum-pixel max-pixel
   :mean-pixel (/ pixel-sum (* out-width out-height))
   :pixel-sum pixel-sum})

{: process-ppm}
