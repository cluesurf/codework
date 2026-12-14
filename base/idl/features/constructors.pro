PRO Rectangle__define
  COMPILE_OPT idl2
  void = { Rectangle, width: 0L, height: 0L, area: 0L }
END

FUNCTION Rectangle::Init, width, height
  COMPILE_OPT idl2
  IF (width LE 0L) || (height LE 0L) THEN RETURN, 0
  self.width = width
  self.height = height
  self.area = width * height
  RETURN, 1
END

FUNCTION Rectangle::GetArea
  COMPILE_OPT idl2
  RETURN, self.area
END

valid_rect = OBJ_NEW('Rectangle', 3L, 6L)
invalid_rect = OBJ_NEW('Rectangle', -1L, 4L)
PRINT, valid_rect.GetArea(), OBJ_VALID(invalid_rect)
END
