; Salience stages organize rules into Check, Carry Out, and Report rulebooks.
(deftemplate chest (slot locked (default TRUE)) (slot open (default FALSE)))

(defrule check-opening-locked
  (declare (salience 30))
  ?req <- (try-open)
  (chest (locked TRUE))
  =>
  (retract ?req)
  (printout t "The chest is locked." crlf))

(defrule carry-out-opening
  (declare (salience 20))
  ?req <- (try-open)
  ?c <- (chest (locked FALSE) (open FALSE))
  =>
  (retract ?req)
  (modify ?c (open TRUE))
  (assert (opened-chest)))

(defrule report-opening
  (declare (salience 10))
  ?ev <- (opened-chest)
  =>
  (retract ?ev)
  (printout t "You open the chest." crlf))

(bind ?c (assert (chest)))
(assert (try-open)) (run)
(modify ?c (locked FALSE)) (assert (try-open)) (run)
