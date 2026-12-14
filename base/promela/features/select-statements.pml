mtype = { readyA, readyB };
chan chA = [1] of { mtype };
chan chB = [1] of { mtype };

init {
  mtype chosen;
  chA ! readyA;
  if
  :: chA ? chosen -> skip
  :: chB ? chosen -> skip
  fi;
  assert(chosen == readyA);
}
