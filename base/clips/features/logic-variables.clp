; Pattern variables unify across facts to solve for unknown segments declaratively.
(defrule solve-append
  (prefix $?head)
  (combined $?head $?target)
  =>
  (printout t "target=" $?target crlf))

(deffacts append-query
  (prefix 1 2)
  (combined 1 2 3 4))

(reset)
(run)
