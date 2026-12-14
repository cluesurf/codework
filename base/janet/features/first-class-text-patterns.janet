# PEG patterns in Janet are ordinary data values composed at runtime.
(def digits '(some :d))
(def pair ~(* ,digits "x" ,digits))
(def search-peg (peg/compile ~(any (+ (<- ,pair) 1))))

(defn match-dimensions [text]
  (first (peg/match search-peg text)))

(print (match-dimensions "size 1920x1080")) # 1920x1080
(print (match-dimensions "size wide"))      # nil
