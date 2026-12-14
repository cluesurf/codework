; COOL classes define shared slot blueprints and per-instance message handlers.
(defclass BANK-ACCOUNT (is-a USER)
  (role concrete)
  (slot owner (type STRING) (create-accessor read-write))
  (slot balance (type NUMBER) (default 0) (create-accessor read-write)))

(defmessage-handler BANK-ACCOUNT deposit primary (?amount)
  (bind ?self:balance (+ ?self:balance ?amount))
  ?self:balance)

(bind ?alice (make-instance of BANK-ACCOUNT (owner "Alice") (balance 100)))
(bind ?bob (make-instance of BANK-ACCOUNT (owner "Bob") (balance 20)))
(printout t (send ?alice deposit 50) crlf)
(printout t (send ?bob get-balance) crlf)
