(eval-and-compile
  (defn factorial [number]
    (if (<= number 1)
      1
      (* number (factorial (- number 1))))))

(defmacro compile-factorial [number]
  (factorial (int number)))

(setv FACT-6 (compile-factorial 6))
(print FACT-6) ; => 720
