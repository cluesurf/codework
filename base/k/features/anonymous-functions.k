/ K creates closures cleanly by projecting a multi-parameter anonymous lambda.
makeAdder:{[step] {[offset;value] value+offset}[step]}

addFive:makeAdder 5
addFive 7           / 12
(makeAdder 10) 3    / 13
