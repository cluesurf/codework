-- Clocked 2-cycle assertion: ack must hold exactly two transitions after req
AG (req -> AX (AX ack))
-- Passing trace witness: req followed two steps later by ack
EF (req && EX (!ack && EX ack))
-- Failing trace witness: req followed two steps later by !ack
EF (req && EX (EX !ack))
