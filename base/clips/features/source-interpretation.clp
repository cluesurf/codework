; Run plain source directly via the CLIPS interpreter with zero build artifacts:
;   clips -f2 source-interpretation.clp
(deffunction hello ()
  (printout t "Hello, Ada!" crlf))

(hello)
