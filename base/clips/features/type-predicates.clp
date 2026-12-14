; User-defined predicates combine instancep, class, and stringp checks safely.
(defclass USER-RECORD (is-a USER)
  (role concrete)
  (slot name (type STRING) (create-accessor read-write)))

(deffunction is-user (?value)
  (and (instancep ?value)
       (eq (class (instance-address ?value)) USER-RECORD)
       (stringp (send ?value get-name))))

(deffunction greet-maybe (?x)
  (if (is-user ?x)
    then (str-cat "Hello " (send ?x get-name))
    else "guest"))

(bind ?ada (make-instance of USER-RECORD (name "Ada")))
(printout t (greet-maybe ?ada) crlf)
(printout t (greet-maybe 42) crlf)
