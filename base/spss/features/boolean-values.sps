INPUT PROGRAM.
  COMPUTE is_ready = 1.
  COMPUTE has_error = 0.
  COMPUTE can_run = is_ready AND NOT has_error.
  COMPUTE blocked = (NOT is_ready) OR has_error.
  END CASE.
  END FILE.
END INPUT PROGRAM.
LIST VARIABLES=can_run blocked.
EXECUTE.
