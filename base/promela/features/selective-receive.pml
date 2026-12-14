mtype = { low, high };
chan mailbox = [4] of { mtype, int };

init {
  mtype tag;
  int hiVal, loVal;
  mailbox ! low, 1;
  mailbox ! high, 9;
  mailbox ?? high, hiVal;
  mailbox ? tag, loVal;
  assert(hiVal == 9 && tag == low && loVal == 1);
}
