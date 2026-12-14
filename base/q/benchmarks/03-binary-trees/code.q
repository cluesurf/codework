/ Binary trees benchmark in Kx Systems q
makeTree:{[depth]
  $[depth<=0; (); (makeTree depth-1; makeTree depth-1)]}

checkTree:{[node]
  $[0=count node; 1; 1+checkTree[node 0]+checkTree[node 1]]}

pow2:{[n]
  r:1;
  i:0;
  while[i<n; r*:2; i+:1];
  r}

runBinaryTrees:{[maxDepth]
  minDepth:4;
  effMax:(minDepth+2)|maxDepth;
  stretchDepth:effMax+1;
  tab:"\t";
  lines:();

  stretch:makeTree stretchDepth;
  lines,:enlist "stretch tree of depth ",(string stretchDepth),tab," check: ",string checkTree stretch;
  stretch:();

  longLived:makeTree effMax;
  depth:minDepth;
  while[depth<=effMax;
    cnt:pow2 (effMax-depth)+minDepth;
    total:0;
    i:0;
    while[i<cnt; total+:checkTree makeTree depth; i+:1];
    lines,:enlist (string cnt),tab," trees of depth ",(string depth),tab," check: ",string total;
    depth+:2];

  lines,:enlist "long lived tree of depth ",(string effMax),tab," check: ",string checkTree longLived;
  lines}
