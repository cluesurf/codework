inline process(ok1, ok2, cleaned) {
  cleaned = false;
  if :: !ok1 -> goto cleanup :: else -> skip fi;
  if :: !ok2 -> goto cleanup :: else -> skip fi;
cleanup:
  cleaned = true
}

init {
  bool done;
  process(true, false, done);
  assert(done == true)
}
