/ Harness for q hello world
args:.z.x
iters:1
i:0
while[i<count args;
  $[("--iterations"~args i) and (i+1)<count args;
    [iters:1|"J"$args[i+1]; i+:2];
    i+:1]]
msg:""
k:0
while[k<iters; msg:greet[]; k+:1]
-1 msg;
exit 0
