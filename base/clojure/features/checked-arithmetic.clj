(defn checked-add-u8 [a b]
  (let [sum (+ a b)]
    (if (> sum 255)
      (throw (ArithmeticException. "u8 overflow"))
      sum)))

(println (checked-add-u8 200 50)) ; => 250
(try
  (checked-add-u8 250 10)
  (catch ArithmeticException err
    (println (.getMessage err)))) ; => u8 overflow

;; Built-in `+` checks 64-bit signed long overflow by default:
(try
  (+ Long/MAX_VALUE 1)
  (catch ArithmeticException err
    (println (.getMessage err)))) ; => long overflow
