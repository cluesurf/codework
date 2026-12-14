-- Mutual exclusion safety on all paths
AG !(cs1 & cs2)

-- Request-response progress on all paths
AG (req -> AF grant)

-- Existential reachability confirming non-vacuous critical section entry
EF cs1
EF cs2
