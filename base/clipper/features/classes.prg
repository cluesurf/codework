#include "hbclass.ch"

CREATE CLASS BankAccount
   VAR owner, balance
   METHOD New( cOwner, nBalance ) INLINE ( ::owner := cOwner, ::balance := nBalance, Self )
   METHOD Deposit( nAmount ) INLINE ( ::balance += nAmount )
ENDCLASS

PROCEDURE Main()
   LOCAL oAda := BankAccount():New( "Ada", 100 )
   LOCAL oGrace := BankAccount():New( "Grace", 100 )
   oAda:Deposit( 50 )
   ? oAda:balance, oGrace:balance // 150 100
   RETURN
