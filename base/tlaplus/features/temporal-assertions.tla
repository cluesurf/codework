---- MODULE TemporalAssertions ----
VARIABLES req, ack, req1, req2
vars == <<req, ack, req1, req2>>

Init == req = FALSE /\ ack = FALSE /\ req1 = FALSE /\ req2 = FALSE
Next ==
    /\ req' \in BOOLEAN
    /\ req1' = req
    /\ req2' = req1
    /\ ack' = req2

\* Clocked property: ack must go high exactly 2 cycles after req.
ReqImpliesAckInTwo == [](req2 => ack)
====
