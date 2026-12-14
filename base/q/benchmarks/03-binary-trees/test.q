/ Harness for q binary trees
args:.z.x
pos:()
iters:1
i:0
while[i<count args;
  $[("--iterations"~args i) and (i+1)<count args;
    [iters:1|"J"$args[i+1]; i+:2];
    [pos,:enlist args i; i+:1]]]
maxDepth:$[0<count pos; "J"$pos 0; 14]
lines:()
k:0
while[k<iters; lines:runBinaryTrees maxDepth; k+:1]
-1 each lines;
exit 0
