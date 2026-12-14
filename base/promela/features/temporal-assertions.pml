bool req = false;
bool ack = false;

active proctype Handshake() {
  req = true;
  req = false;
  ack = true;
  ack = false;
}

ltl ack_after_two_steps { [] (req -> X X ack) }
