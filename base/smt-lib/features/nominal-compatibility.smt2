(set-logic ALL)
(declare-datatype Account ((mk-account (account-id Int))))
(declare-datatype Customer ((mk-customer (customer-id Int))))
(define-fun closeAccount ((account Account)) Int
  (account-id account))
(declare-const closedId Int)
(assert (= closedId (closeAccount (mk-account 1))))
; (closeAccount (mk-customer 1)) is rejected by nominal sort checking
(check-sat)
(get-value (closedId))
