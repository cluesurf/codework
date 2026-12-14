args:x
pos:()
iters:1
i:0
while[i<#args;
  $[(args[i]~"--iterations")&(i+1)<#args;
    [iters:1|`I$args[i+1]; i+:2];
    [pos,: ,args[i]; i+:1]]]
raw:1:pos[0]
topN:$[1<#pos; `I$pos[1]; 10]
lines:()
k:0
while[k<iters; lines:countWords[raw;topN]; k+:1]
`0:lines
\\
