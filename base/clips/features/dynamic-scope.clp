; Defglobal bindings resolve dynamically from the active call context.
(defglobal ?*scale* = 2)

(deffunction scaled (?value)
  (* ?value ?*scale*))

(deffunction with-scale-ten (?value)
  (bind ?previous ?*scale*)
  (bind ?*scale* 10)
  (bind ?result (scaled ?value))
  (bind ?*scale* ?previous)
  ?result)

(printout t (scaled 4) crlf)
(printout t (with-scale-ten 4) crlf)
