PRO Vec2__define
  COMPILE_OPT idl2
  void = { Vec2, INHERITS IDL_Object, x: 0L, y: 0L }
END

FUNCTION Vec2::Init, x, y
  COMPILE_OPT idl2
  self.x = x
  self.y = y
  RETURN, 1
END

FUNCTION Vec2::_overloadPlus, left, right
  COMPILE_OPT idl2
  RETURN, OBJ_NEW('Vec2', left.x + right.x, left.y + right.y)
END

FUNCTION Vec2::ToString
  COMPILE_OPT idl2
  RETURN, `Vec2(${self.x}, ${self.y})`
END

sum_vec = OBJ_NEW('Vec2', 1L, 2L) + OBJ_NEW('Vec2', 3L, 4L)
PRINT, sum_vec.ToString()
END
