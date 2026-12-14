PROC pointerDemo()
  DEF values:PTR TO LONG, ptr:PTR TO LONG, third, diff
  values := [10, 20, 30, 40]
  ptr := values
  third := ptr[2]
  diff := ({ptr[3]} - ptr) / SIZEOF LONG
ENDPROC third, diff
