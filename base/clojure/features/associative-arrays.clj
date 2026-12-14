(def initial-scores {"ada" 95
                     "lin" 88
                     "sam" 91})

(def updated-scores (assoc initial-scores "lin" 92))

(println (get updated-scores "lin")) ; => 92
(println (get updated-scores "ada")) ; => 95
