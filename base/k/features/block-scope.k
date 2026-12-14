/ Each brace-delimited lambda establishes its own local variable scope.
blockScopeDemo:{[]
  total:10
  innerTotal:{total:25; total}[]
  (innerTotal;total)}

blockScopeDemo[]   / 25 10
