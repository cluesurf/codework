args:x
pos:()
iters:1
i:0
while[i<#args;
  $[(args[i]~"--iterations")&(i+1)<#args;
    [iters:1|`I$args[i+1]; i+:2];
    [pos,: ,args[i]; i+:1]]]
maxDepth:$[0<#pos; `I$pos[0]; 14]
lines:()
k:0
while[k<iters; lines:runBinaryTrees[maxDepth]; k+:1]
`0:lines
\\
