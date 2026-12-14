/ Word frequency counter in Kx Systems q
countWords:{[raw;topN]
  codes:"i"$raw;
  up:(codes>=65) and codes<=90;
  codes+:32*up;
  alpha:(codes>=97) and codes<=122;
  if[0=sum alpha; :enlist "total 0 unique 0"];
  chars:"c"$codes;
  padded:0b,alpha,0b;
  starts:where (1_padded)>-1_padded;
  ends:where (1_padded)<-1_padded;
  totalWords:count starts;
  words:{[c;s;e] c[s+til e-s]}[chars]'[starts;ends];
  grouped:group words;
  uniq:key grouped;
  cnts:count each value grouped;
  lexOrder:iasc uniq;
  uniq:uniq lexOrder;
  cnts:cnts lexOrder;
  cntOrder:idesc cnts;
  uniq:uniq cntOrder;
  cnts:cnts cntOrder;
  limit:(0|topN)&count uniq;
  lines:{[w;c] w," ",string c}'[limit#uniq;limit#cnts];
  lines,:enlist "total ",(string totalWords)," unique ",string count uniq;
  lines}
