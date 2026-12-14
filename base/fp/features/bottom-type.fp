# Bottom (?) represents undefined computation and propagates strictly
Def fail = ~?
Def requirePositive = (gt o [id, ~0] -> id ; fail)

requirePositive : 7
requirePositive : -3
