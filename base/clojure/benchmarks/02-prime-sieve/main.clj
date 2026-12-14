(let [args (vec *command-line-args*)
      limit (if (>= (count args) 1)
              (Integer/parseInt (nth args 0))
              1000000)]
  (if (< limit 2)
    (println "0 0 0")
    (let [^booleans is-composite (boolean-array (inc limit))
          limit64 (long limit)]
      (loop [p 2]
        (when (<= (* (long p) (long p)) limit64)
          (when (not (aget is-composite p))
            (loop [m (* p p)]
              (when (<= m limit)
                (aset is-composite m true)
                (recur (+ m p)))))
          (recur (inc p))))
      (loop [i 2
             cnt 0
             last-prime 0
             total (long 0)]
        (if (<= i limit)
          (if (aget is-composite i)
            (recur (inc i) cnt last-prime total)
            (recur (inc i) (inc cnt) i (+ total (long i))))
          (println (str cnt " " last-prime " " total)))))))
