; Local variables stay confined to each deffunction frame and never shadow callees.
(defglobal ?*base* = 10)

(deffunction add-base (?x)
  (bind ?base ?*base*)
  (+ ?x ?base))

(deffunction call-with-local-base ()
  (bind ?base 100)
  (add-base 5))

(printout t (call-with-local-base) crlf)
