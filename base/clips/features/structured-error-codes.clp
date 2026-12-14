; CLIPS prefixes every diagnostic with a stable code such as [CSTRNCHK1] or [EXPRNPSR3].
; Evaluating (assert (typed-item (count "abc"))) reports:
; [CSTRNCHK1] A literal slot value found in the assert command does not match
; the allowed types for slot count.
(deftemplate typed-item
  (slot count (type INTEGER)))

(deffunction check-count ()
  (bind ?fact (assert (typed-item (count 42))))
  (printout t (fact-slot-value ?fact count) crlf))

(check-count)
