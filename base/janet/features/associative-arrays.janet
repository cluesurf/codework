(defn lookup-updated-score [name]
  (def scores @{"ada" 95 "lin" 88 "sam" 91})
  (put scores "lin" 92)
  (scores name))

(print (lookup-updated-score "lin")) # 92
(print (lookup-updated-score "ada")) # 95
