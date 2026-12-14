; A COOL class inherits slots and message handlers from multiple base classes.
(defclass PRINTABLE (is-a USER) (role concrete))
(defclass SERIALIZABLE (is-a USER) (role concrete))
(defclass DOCUMENT (is-a PRINTABLE SERIALIZABLE) (role concrete))

(defmessage-handler PRINTABLE print-label primary ()
  "label")

(defmessage-handler SERIALIZABLE to-bytes primary ()
  (create$ 1 2))

(bind ?doc (make-instance of DOCUMENT))
(printout t (send ?doc print-label) crlf)
(printout t (send ?doc to-bytes) crlf)
