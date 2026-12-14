; Unconditional jump to shared cleanup label when either check fails
Unterprogramm process(ok1, ok2):
  Wenn ok1 = 0:
    Gehe zu cleanup
  Ende
  Wenn ok2 = 0:
    Gehe zu cleanup
  Ende
  1 = status
cleanup:
  0 = offen
Ende process
