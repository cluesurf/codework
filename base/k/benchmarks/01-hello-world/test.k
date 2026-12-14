args:x
iters:1
i:0
while[i<#args;
  $[(args[i]~"--iterations")&(i+1)<#args;
    [iters:1|`I$args[i+1]; i+:2];
    i+:1]]
msg:""
k:0
while[k<iters; msg:greet[]; k+:1]
`0:msg
\\
