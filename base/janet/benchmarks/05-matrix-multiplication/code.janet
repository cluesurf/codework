(defn is-space? [b]
  (or (= b 32) (= b 9) (= b 10) (= b 13)))

(defn parse-numbers [text]
  (def nums @[])
  (def len (length text))
  (var i 0)
  (while (< i len)
    (while (and (< i len) (is-space? (text i)))
      (++ i))
    (when (< i len)
      (def start i)
      (while (and (< i len) (not (is-space? (text i))))
        (++ i))
      (def tok (string/slice text start i))
      (def val (scan-number tok))
      (when (nil? val)
        (error (string "Invalid number: " tok)))
      (array/push nums val)))
  nums)

(defn multiply-matrices [text]
  (def nums (parse-numbers text))
  (def n (math/floor (nums 0)))
  (def count (* n n))
  (def a (array/slice nums 1 (+ 1 count)))
  (def b (array/slice nums (+ 1 count) (+ 1 (* 2 count))))
  (def c (array/new-filled count 0.0))

  (for i 0 n
    (def i-row (* i n))
    (for k 0 n
      (def aik (a (+ i-row k)))
      (def k-row (* k n))
      (for j 0 n
        (def idx (+ i-row j))
        (put c idx (+ (c idx) (* aik (b (+ k-row j))))))))

  (var trace 0.0)
  (for i 0 n
    (+= trace (c (+ (* i n) i))))

  (var total-sum 0.0)
  (for i 0 count
    (+= total-sum (c i)))

  (def mid (math/floor (/ n 2)))
  {:size n
   :trace trace
   :sum total-sum
   :corners [(c 0) (c (+ (* mid n) mid)) (c (- count 1))]})
