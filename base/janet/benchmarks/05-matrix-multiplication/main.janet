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

(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet main.janet <input_file>")
    (os/exit 1))
  (def nums (parse-numbers (slurp input-path)))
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
  (def c00 (c 0))
  (def cmid (c (+ (* mid n) mid)))
  (def clast (c (- count 1)))

  (print (string/format "size %.0f" n))
  (print (string/format "trace %.6f" trace))
  (print (string/format "sum %.6f" total-sum))
  (print (string/format "corners %.6f %.6f %.6f" c00 cmid clast)))
