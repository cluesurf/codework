(def greeting "Hello, \"world\"\n")

(def char-count (count greeting))
(def ends-with-newline (= \newline (last greeting)))

(println char-count)        ; => 15
(println ends-with-newline) ; => true
(print greeting)
