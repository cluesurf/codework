formatFixed6:{[v]
  clean:$[(absV:$[v<0;-v;v])<1e-12; 0.0; v]
  neg:clean<0.0
  mag:$[neg; -clean; clean]
  scaled:_0.5+mag*1000000.0
  whole:_scaled%1000000
  frac:scaled-1000000*whole
  fstr:$frac
  while[6>#fstr; fstr:"0",fstr]
  prefix:$[neg&(scaled>0); "-"; ""]
  prefix,($whole),".",fstr}

parseMatrices:{[raw]
  ws:(raw=" ")|(raw="\t")|(raw="\n")|(raw="\r")
  clean:" "@&ws
  txt:@[raw;&ws;:;" "]
  toks:(" "\txt)
  toks:toks@&0<#:'toks
  n:`I$toks[0]
  cnt:n*n
  vals:`F$'1_toks
  left:(n;n)#cnt#vals
  right:(n;n)#cnt#cnt_vals
  (n; left; right)}

multiplyMatrices:{[data]
  n:data 0
  left:data 1
  right:data 2
  prod:left(+/*)/:+right
  tr:+/{[m;i] m[i;i]}[prod]'!n
  total:+/,/prod
  mid:_n%2
  c00:prod[0;0]
  cmid:prod[mid;mid]
  clast:prod[n-1;n-1]
  ("size ",$n;
   "trace ",formatFixed6[tr];
   "sum ",formatFixed6[total];
   "corners ",formatFixed6[c00]," ",formatFixed6[cmid]," ",formatFixed6[clast])}
