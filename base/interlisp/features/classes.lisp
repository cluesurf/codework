(* Xerox PARC LOOPS class system on Interlisp-D *)
(DEFCLASS BANK-ACCOUNT
  (MetaClass Class)
  (Supers Object)
  (InstanceVariables
    (OWNER NIL)
    (BALANCE 0)))

(DEFMETH (BANK-ACCOUNT DEPOSIT) (SELF AMOUNT)
  (SETQ BALANCE (IPLUS BALANCE AMOUNT)))

(PROG ((ADA (<- ($ BANK-ACCOUNT) NEW))
       (LIN (<- ($ BANK-ACCOUNT) NEW)))
  (<- ADA DEPOSIT 50)
  (PRINT (LIST (@ ADA BALANCE) (@ LIN BALANCE))))
