FUNCTION permissions, role
  COMPILE_OPT idl2
  perms = LIST()
  ; IDL SWITCH falls through into subsequent cases unless BREAK is present.
  SWITCH role OF
    'admin': perms.Add, 'delete'
    'editor': perms.Add, 'write'
    'viewer': perms.Add, 'read'
  ENDSWITCH
  RETURN, perms.ToArray()
END

PRINT, permissions('admin')
PRINT, permissions('viewer')
END
