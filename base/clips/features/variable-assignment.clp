; bind initializes and reassigns a mutable variable in place.
(deffunction track-score ()
  (bind ?score 10)
  (bind ?score (+ ?score 15))
  (bind ?score 40)
  ?score)

(printout t (track-score) crlf)
