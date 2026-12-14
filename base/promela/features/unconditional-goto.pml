int cleanups = 0;

inline process(ok1, ok2) {
  if
  :: !ok1 -> goto cleanup
  :: else -> skip
  fi;
  if
  :: !ok2 -> goto cleanup
  :: else -> skip
  fi;
  printf("work complete\n");
cleanup:
  cleanups++;
}

init {
  process(true, false);
  assert(cleanups == 1);
}
