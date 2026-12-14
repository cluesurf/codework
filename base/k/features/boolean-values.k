/ K represents truth values as 1 (true) and 0 (false); K4 also provides 1b/0b.
isReady:1
hasError:0

canProceed:isReady&~hasError    / 1
shouldStop:(~isReady)|hasError  / 0
disjunction:0|(3>5)             / 0
intBranch:$[1;"truthy";"falsy"] / integers work directly as branch conditions
(canProceed;shouldStop;disjunction;intBranch)
