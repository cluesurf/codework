  PROGRAM
  MAP
SumWorker PROCEDURE(STRING slotTag)
  END
partA LONG(0)
partB LONG(0)
doneA BYTE(0)
doneB BYTE(0)

  CODE
  START(SumWorker, 25000, 'A')
  START(SumWorker, 25000, 'B')
  LOOP WHILE NOT (doneA AND doneB)
    YIELD()
  END
  MESSAGE(partA + partB)

SumWorker PROCEDURE(STRING slotTag)
  CODE
  IF slotTag = 'A'
    partA = 1 + 2 + 3
    doneA = TRUE
  ELSE
    partB = 4 + 5 + 6
    doneB = TRUE
  END
