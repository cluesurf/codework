---- MODULE ClockedAck ----
EXTENDS Integers
(* --fair algorithm Handshake {
  variables cycle = 0, req = FALSE, ack = FALSE;
  {
    RaiseReq: req := TRUE; cycle := 1;
    WaitOne:  cycle := 2;
    RaiseAck: ack := TRUE; cycle := 3;
  }
} *)
AckAfterTwoCycles == [](req => <>(ack /\ cycle = 3))
====
