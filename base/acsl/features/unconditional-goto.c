/*@ assigns \nothing;
  @ ensures \result == 1;
  @*/
int process(int ok1, int ok2) {
  int cleaned = 0;
  if (!ok1) goto cleanup;
  if (!ok2) goto cleanup;
cleanup:
  cleaned += 1;
  //@ assert cleaned == 1;
  return cleaned;
}
