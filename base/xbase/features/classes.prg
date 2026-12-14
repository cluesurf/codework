#include "hbclass.ch"

CREATE CLASS BankAccount
   VAR cOwner
   VAR nBalance INIT 0
   METHOD New( cOwner, nBalance ) CONSTRUCTOR
   METHOD Deposit( nAmount )
ENDCLASS

METHOD New( cOwner, nBalance ) CLASS BankAccount
   ::cOwner   := cOwner
   ::nBalance := nBalance
   RETURN Self

METHOD Deposit( nAmount ) CLASS BankAccount
   ::nBalance += nAmount
   RETURN ::nBalance
