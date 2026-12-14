#COMPILE EXE
#DIM ALL

CLASS BankAccount
  INSTANCE owner AS STRING
  INSTANCE balance AS LONG
  INTERFACE IAccount : INHERIT IUNKNOWN
    METHOD Setup(BYVAL who AS STRING, BYVAL initial AS LONG)
      owner = who : balance = initial
    END METHOD
    METHOD Deposit(BYVAL amount AS LONG) AS LONG
      balance = balance + amount
      METHOD = balance
    END METHOD
    PROPERTY GET CurrentBalance() AS LONG
      PROPERTY = balance
    END PROPERTY
  END INTERFACE
END CLASS

FUNCTION PBMAIN() AS LONG
  LOCAL a1, a2 AS IAccount
  a1 = CLASS "BankAccount" : a2 = CLASS "BankAccount"
  a1.Setup("Ada", 100) : a2.Setup("Ben", 40)
  STDOUT FORMAT$(a1.Deposit(50)) & " " & FORMAT$(a2.CurrentBalance)
END FUNCTION
