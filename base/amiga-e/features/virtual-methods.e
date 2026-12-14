OBJECT animal
ENDOBJECT
PROC sound() OF animal IS '...'

OBJECT dog OF animal
ENDOBJECT
PROC sound() OF dog IS 'woof'

OBJECT cat OF animal
ENDOBJECT
PROC sound() OF cat IS 'meow'

PROC main()
  DEF d:PTR TO dog, c:PTR TO cat, pets:PTR TO LONG, a:PTR TO animal, i
  NEW d; NEW c
  pets := [d, c]
  FOR i := 0 TO ListLen(pets) - 1
    a := pets[i]
    WriteF('\s\n', a.sound())
  ENDFOR
  END d; END c
ENDPROC
