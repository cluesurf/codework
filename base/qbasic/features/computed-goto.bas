DECLARE FUNCTION DispatchOp$ (opcode AS INTEGER)
PRINT DispatchOp$(1); " "; DispatchOp$(2); " "; DispatchOp$(3)
END

FUNCTION DispatchOp$ (opcode AS INTEGER)
  ON opcode GOTO L1, L2, L3
  DispatchOp$ = "unknown"
  EXIT FUNCTION
L1:
  DispatchOp$ = "add"
  EXIT FUNCTION
L2:
  DispatchOp$ = "sub"
  EXIT FUNCTION
L3:
  DispatchOp$ = "mul"
END FUNCTION
