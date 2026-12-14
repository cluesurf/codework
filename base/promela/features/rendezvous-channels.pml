mtype = { ping };
chan syncCh = [0] of { mtype };
bool sent = false;

proctype Sender() {
  syncCh ! ping;
  sent = true;
}

init {
  mtype msg;
  run Sender();
  syncCh ? msg;
  assert(msg == ping);
}
