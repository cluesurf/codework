/ Harness for q prime sieve
args:.z.x
pos:()
iters:1
i:0
while[i<count args;
  $[("--iterations"~args i) and (i+1)<count args;
    [iters:1|"J"$args[i+1]; i+:2];
    [pos,:enlist args i; i+:1]]]
limit:$[0<count pos; "J"$pos 0; 1000000]
res:0 0 0
k:0
while[k<iters; res:sievePrimes limit; k+:1]
-1 " " sv string res;
exit 0
