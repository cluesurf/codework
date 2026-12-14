OBJECT rectangle
  width:LONG
  height:LONG
  area:LONG
ENDOBJECT

PROC init(w, h) OF rectangle
  IF (w <= 0) OR (h <= 0) THEN Raise("BADR")
  self.width := w
  self.height := h
  self.area := w * h
ENDPROC

PROC main()
  DEF r:PTR TO rectangle
  NEW r.init(3, 6)
  WriteF('area = \d\n', r.area)
  END r
ENDPROC
