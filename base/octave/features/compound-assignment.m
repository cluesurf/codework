function counts = bumpSlot(counts, getIndex)
  counts(getIndex()) += 5;
endfunction

function idx = nextSlot()
  global callCounter;
  callCounter += 1;
  idx = 2;
endfunction

global callCounter;
callCounter = 0;
updated = bumpSlot([10, 20, 30], @nextSlot);
printf("slot=%d calls=%d\n", updated(2), callCounter);
