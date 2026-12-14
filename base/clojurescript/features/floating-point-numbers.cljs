(defn circle-area [radius]
  (* 3.141592653589793 radius radius))

(let [area (circle-area 2.5)
      inf (/ 1.0 0.0)
      nan-val (/ 0.0 0.0)]
  (assert (< (js/Math.abs (- area 19.634954084936208)) 1e-12))
  (assert (= inf js/Infinity))
  (assert (and (js/isNaN nan-val) (not= nan-val nan-val))))
