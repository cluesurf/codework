/ Dense IEEE-754 double matrix multiplication in Kx Systems q
formatFixed6:{[v]
  clean:$[(abs v)<1e-12; 0f; v];
  isNeg:clean<0f;
  mag:abs clean;
  scaled:"j"$floor 0.5+mag*1000000f;
  whole:scaled div 1000000;
  frac:scaled mod 1000000;
  fstr:string frac;
  while[6>count fstr; fstr:"0",fstr];
  prefix:$[isNeg and scaled>0; "-"; ""];
  prefix,(string whole),".",fstr}

parseMatrices:{[raw]
  ws:raw in " \t\n\r";
  txt:@[raw;where ws;:;" "];
  toks:" " vs txt;
  toks:toks where 0<count each toks;
  n:"J"$toks 0;
  cnt:n*n;
  vals:"F"$1_toks;
  left:(n;n)#cnt#vals;
  right:(n;n)#cnt#cnt_vals;
  (n; left; right)}

multiplyMatrices:{[data]
  n:data 0;
  left:data 1;
  right:data 2;
  prod:left mmu right;
  tr:sum prod ./: flip (til n; til n);
  total:sum raze prod;
  mid:n div 2;
  c00:prod[0;0];
  cmid:prod[mid;mid];
  clast:prod[n-1;n-1];
  ("size ",string n;
   "trace ",formatFixed6 tr;
   "sum ",formatFixed6 total;
   "corners ",(formatFixed6 c00)," ",(formatFixed6 cmid)," ",formatFixed6 clast)}
