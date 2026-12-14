/ Harness for q expression evaluator
args:.z.x
pos:()
iters:1
i:0
while[i<count args;
  $[("--iterations"~args i) and (i+1)<count args;
    [iters:1|"J"$args[i+1]; i+:2];
    [pos,:enlist args i; i+:1]]]
raw:"c"$read1 hsym `$pos 0
lines:()
k:0
while[k<iters; lines:evaluateLines raw; k+:1]
-1 each lines;
exit 0
