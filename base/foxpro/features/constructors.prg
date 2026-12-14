LOCAL rect, badRect
rect = CREATEOBJECT("Rectangle", 3, 6)
? rect.area  && 18
badRect = CREATEOBJECT("Rectangle", -1, 4)  && .NULL. (rejected)

DEFINE CLASS Rectangle AS Custom
  width = 0
  height = 0
  area = 0
  FUNCTION Init(nWidth, nHeight)
    IF nWidth <= 0 OR nHeight <= 0
      RETURN .F.
    ENDIF
    THIS.width = nWidth
    THIS.height = nHeight
    THIS.area = nWidth * nHeight
  ENDFUNC
ENDDEFINE
