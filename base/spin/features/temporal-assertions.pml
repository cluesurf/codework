bool req = false;
bool ack = false;

ltl reqAckTwoCycles { [] (req -> X X ack) }

active proctype Handshake() {
  req = true;
  req = false;
  ack = true;
  ack = false
}
