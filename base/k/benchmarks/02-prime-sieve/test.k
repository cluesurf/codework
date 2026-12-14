args:x
pos:()
iters:1
i:0
while[i<#args;
  $[(args[i]~"--iterations")&(i+1)<#args;
    [iters:1|`I$args[i+1]; i+:2];
    [pos,: ,args[i]; i+:1]]]
limit:$[0<#pos; `I$pos[0]; 1000000]
res:0 0 0
k:0
while[k<iters; res:sievePrimes[limit]; k+:1]
`0:" "/$res
\\
