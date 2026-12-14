mtype = { LOW, HIGH };

init {
  chan mailbox = [4] of { mtype, int };
  int hiVal; int loVal;
  mailbox ! LOW, 1;
  mailbox ! HIGH, 9;
  // Random receive (??) extracts matching HIGH out of order
  mailbox ?? HIGH, hiVal;
  mailbox ? LOW, loVal;
  assert(hiVal == 9 && loVal == 1)
}
