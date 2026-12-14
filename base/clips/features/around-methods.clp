; Around message-handlers wrap primary handlers and delegate via call-next-handler.
(defglobal ?*audit-log* = (create$))

(defclass ORDER (is-a USER)
  (role concrete)
  (slot amount (type INTEGER) (default 0) (create-accessor read-write)))

(defclass AUDITED-ORDER (is-a ORDER)
  (role concrete)
  (slot skip (type SYMBOL) (allowed-symbols FALSE TRUE) (default FALSE) (create-accessor read-write)))

(defmessage-handler ORDER compute primary ()
  ?self:amount)

(defmessage-handler AUDITED-ORDER compute around ()
  (if (eq ?self:skip TRUE)
    then 0
    else
      (bind ?*audit-log* (create$ ?*audit-log* "before"))
      (+ 5 (call-next-handler))))

(bind ?normal (make-instance of AUDITED-ORDER (amount 20)))
(bind ?skipped (make-instance of AUDITED-ORDER (amount 20) (skip TRUE)))
(printout t (send ?normal compute) " log=" ?*audit-log* crlf)
(printout t (send ?skipped compute) crlf)
