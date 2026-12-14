mtype = { PING };
bool sent = false;

proctype Sender(chan sync) {
  sync ! PING;
  sent = true
}

init {
  chan sync = [0] of { mtype };
  mtype msg;
  run Sender(sync);
  sync ? msg;
  assert(msg == PING)
}
