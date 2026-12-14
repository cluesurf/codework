(defmodule bank-account
  (syntax (syntax-0)
   import (level-0)
   export (<bank-account> deposit))

  (defclass <bank-account> ()
    ((owner accessor: account-owner keyword: owner:)
     (balance accessor: account-balance keyword: balance: default: 0)))

  (defgeneric deposit (account amount))
  (defmethod deposit ((account <bank-account>) (amount <integer>))
    (setter account-balance account (+ (account-balance account) amount))
    (account-balance account))

  (deflocal first (make <bank-account> owner: "Ada" balance: 100))
  (deflocal second (make <bank-account> owner: "Lin" balance: 100))
  (print (list (deposit first 50) (account-balance second))))
