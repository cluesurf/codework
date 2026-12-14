(defreader vec
  (.slurp-space &reader)
  (assert (= (.getc &reader) "[") "expected opening bracket")
  (setv items (list (.parse-forms-until &reader "]")))
  `#(~@items))

(setv values #vec [10 20 30])
(print values)         ; => (10, 20, 30)
(print (get values 1)) ; => 20
