mtype = { READY_A, READY_B };

init {
  chan chA = [1] of { mtype };
  chan chB = [1] of { mtype };
  mtype picked;
  chA ! READY_A;
  if
  :: chA ? picked -> skip
  :: chB ? picked -> skip
  fi;
  assert(picked == READY_A)
}
