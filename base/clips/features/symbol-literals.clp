; Unquoted identifiers are interned symbols compared by identity with eq.
(deffunction compare-symbols ()
  (bind ?left ready)
  (bind ?right ready)
  (bind ?other paused)
  (printout t (eq ?left ?right) crlf)
  (printout t (eq ?left ?other) crlf))

(compare-symbols)
