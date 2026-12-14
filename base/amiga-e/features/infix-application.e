PROC divides(a, b) IS (Mod(b, a) = 0)

PROC main()
  DEF ok
  ok := (Mod(12, 3) = 0) AND divides(3, 12)
  WriteF('\d\n', ok)
ENDPROC
