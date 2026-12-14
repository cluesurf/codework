OBJECT secretCounter
PRIVATE
  count:LONG
ENDOBJECT

PROC next() OF secretCounter
  self.count := self.count + 1
ENDPROC self.count

PROC main()
  DEF c:PTR TO secretCounter
  NEW c
  WriteF('\d \d\n', c.next(), c.next())
  -> Direct access c.count outside secretCounter is rejected
  END c
ENDPROC
