PRO Printable__define
  COMPILE_OPT idl2
  void = { Printable, tag: 'label' }
END

FUNCTION Printable::PrintLabel
  COMPILE_OPT idl2
  RETURN, 'label'
END

PRO Serializable__define
  COMPILE_OPT idl2
  void = { Serializable, version: 1B }
END

FUNCTION Serializable::ToBytes
  COMPILE_OPT idl2
  RETURN, [1B, 2B]
END

PRO Document__define
  COMPILE_OPT idl2
  void = { Document, INHERITS Printable, INHERITS Serializable }
END

doc = OBJ_NEW('Document')
PRINT, doc.PrintLabel()
PRINT, doc.ToBytes()
END
