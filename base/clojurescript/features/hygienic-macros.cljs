;; Defined in a ClojureScript macro namespace (.clj / .cljc)
(defmacro swap-pair! [a b]
  `(let [temp# @~a]
     (reset! ~a @~b)
     (reset! ~b temp#)))

;; Caller variable `temp` does not collide with auto-gensym `temp#`
(let [temp (atom 1)
      other (atom 2)]
  (swap-pair! temp other)
  (assert (= [@temp @other] [2 1])))
