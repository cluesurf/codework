* Executed directly via: stats -production hello.sps (or pspp hello.sps).
INPUT PROGRAM.
  STRING msg (A16).
  COMPUTE msg = 'Hello, Ada!'.
  END CASE.
  END FILE.
END INPUT PROGRAM.
PRINT / msg.
EXECUTE.
