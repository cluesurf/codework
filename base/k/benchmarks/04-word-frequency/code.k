countWords:{[raw;topN]
  codes:`i$raw
  up:(codes>=65)&codes<=90
  codes:codes+32*up
  alpha:(codes>=97)&codes<=122
  $[0=+/alpha; :,"total 0 unique 0"; ]
  chars:`c$codes
  padded:0,alpha,0
  starts:&(1_padded)>-1_padded
  ends:&(1_padded)<-1_padded
  totalWords:#starts
  words:{[c;s;e] c[s+!e-s]}[chars]'[starts;ends]
  grouped:=words
  uniq:!grouped
  counts:#'.grouped
  lexOrd:<uniq
  uniq:uniq[lexOrd]
  counts:counts[lexOrd]
  cntOrd:>counts
  uniq:uniq[cntOrd]
  counts:counts[cntOrd]
  limit:(0|topN)&#uniq
  lines:{[w;c] w," ",$c}'[limit#uniq;limit#counts]
  lines,: ,"total ",($totalWords)," unique ",($#uniq)
  lines}
