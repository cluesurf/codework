(def iso-date-peg
  (peg/compile
    '(* (<- (repeat 4 :d)) "-" (<- (repeat 2 :d)) "-" (<- (repeat 2 :d)) -1)))

(defn reformat [text]
  (when-let [[year month day] (peg/match iso-date-peg text)]
    (string/format "%s/%s/%s" month day year)))

(print (reformat "2026-12-13")) # 12/13/2026
(print (reformat "1999-01-05")) # 01/05/1999
