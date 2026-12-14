MACHINE ReplSession
VARIABLES x
INVARIANT x : INT
INITIALISATION x := 21
OPERATIONS
  res <-- doubleX =
  BEGIN
    // Interactive ProB REPL: probcli -repl ReplSession.mch -> x * 2 = 42
    res := x * 2
  END
END
