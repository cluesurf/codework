; while tests its condition before entering the body, running zero times when false.
(deffunction halvings (?n)
  (bind ?steps 0)
  (while (> ?n 1) do
    (bind ?n (div ?n 2))
    (bind ?steps (+ ?steps 1)))
  ?steps)

(printout t (halvings 16) crlf)
(printout t (halvings 1) crlf)
