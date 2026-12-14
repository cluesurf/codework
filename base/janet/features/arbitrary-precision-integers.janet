# Uses the ecosystem `janet-big` library (jpm install https://github.com/andrewchambers/janet-big).
(import big)

(defn big-factorial [limit]
  (var product (big/int 1))
  (for step 2 (+ limit 1)
    (set product (* product step)))
  product)

(def power-of-two (big/pow (big/int 2) 100))
(def factorial-thirty (big-factorial 30))

(print power-of-two)     # 1267650600228229401496703205376
(print factorial-thirty) # 265252859812191058636308480000000
