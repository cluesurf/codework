(defn lookup-updated-score [name]
  (setv scores {"ada" 95 "lin" 88 "sam" 91})
  (setv (get scores "lin") 92)
  (get scores name))

(print (lookup-updated-score "lin")) ; => 92
(print (lookup-updated-score "ada")) ; => 95
