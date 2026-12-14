makeTree:{[depth]
  $[depth<=0; (); (makeTree[depth-1]; makeTree[depth-1])]}

checkTree:{[node]
  $[0=#node; 1; 1+checkTree[node 0]+checkTree[node 1]]}

pow2:{[n]
  r:1
  i:0
  while[i<n; r*:2; i+:1]
  r}

runBinaryTrees:{[maxDepth]
  minDepth:4
  effMax:(minDepth+2)|maxDepth
  stretchDepth:effMax+1
  tab:"\t"
  lines:()

  stretch:makeTree[stretchDepth]
  lines,: ,"stretch tree of depth ",($stretchDepth),tab," check: ",($checkTree[stretch])
  stretch:()

  longLived:makeTree[effMax]
  depth:minDepth
  while[depth<=effMax;
    count:pow2[effMax-depth+minDepth]
    total:0
    i:0
    while[i<count; total+:checkTree[makeTree[depth]]; i+:1]
    lines,: ,($count),tab," trees of depth ",($depth),tab," check: ",($total)
    depth+:2]

  lines,: ,"long lived tree of depth ",($effMax),tab," check: ",($checkTree[longLived])
  lines}
