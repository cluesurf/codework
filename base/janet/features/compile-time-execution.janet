(def factorial-six
  (comptime
    (do
      (defn factorial [number]
        (if (<= number 1)
          1
          (* number (factorial (- number 1)))))
      (factorial 6))))

(print factorial-six) # 720
