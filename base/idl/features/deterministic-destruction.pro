PRO ScopeGuard__define
  COMPILE_OPT idl2
  void = { ScopeGuard, name: '', log: OBJ_NEW() }
END

FUNCTION ScopeGuard::Init, name, log
  COMPILE_OPT idl2
  self.name = name
  self.log = log
  RETURN, 1
END

PRO ScopeGuard::Cleanup
  COMPILE_OPT idl2
  self.log.Add, 'drop:' + self.name
END

PRO run_inner_scope, log
  COMPILE_OPT idl2
  inner = OBJ_NEW('ScopeGuard', 'inner', log)
END

PRO run_outer_scope, log
  COMPILE_OPT idl2
  outer = OBJ_NEW('ScopeGuard', 'outer', log)
  run_inner_scope, log
END

log = LIST()
run_outer_scope, log
PRINT, log.ToArray()
END
