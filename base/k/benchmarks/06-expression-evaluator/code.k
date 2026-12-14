isIdent:{[tok]
  $[0=#tok; :0; ]
  c:`i$tok
  c0:c 0
  ok0:((c0>=65)&c0<=90)|((c0>=97)&c0<=122)|(c0=95)
  $[~ok0; :0; ]
  r:1_c
  &/((r>=65)&r<=90)|((r>=97)&r<=122)|((r>=48)&r<=57)|(r=95)}

isDigits:{[s]
  $[0=#s; :0; ]
  c:`i$s
  &/(c>=48)&c<=57}

isNumber:{[tok]
  $[0=#tok; :0; ]
  body:$["-"=tok 0; 1_tok; tok]
  dots:&body="."
  $[0=#dots; :isDigits[body]; ]
  $[1<#dots; :0; ]
  d:dots 0
  isDigits[d#body]&isDigits[(d+1)_body]}

formatFixed6:{[v]
  clean:$[($[v<0;-v;v])<1e-12; 0.0; v]
  neg:clean<0.0
  mag:$[neg; -clean; clean]
  scaled:_0.5+mag*1000000.0
  whole:_scaled%1000000
  frac:scaled-1000000*whole
  fstr:$frac
  while[6>#fstr; fstr:"0",fstr]
  prefix:$[neg&(scaled>0); "-"; ""]
  prefix,($whole),".",fstr}

tokenize:{[line]
  toks:()
  n:#line
  i:0
  while[i<n;
    ch:line i
    $[(ch=" ")|(ch="\t")|(ch="\r")|(ch="\n"); i+:1;
      (ch="(")|(ch=")"); [toks,: ,,ch; i+:1];
      [st:i
       while[(i<n)&~((line[i]=" ")|(line[i]="\t")|(line[i]="\r")|(line[i]="\n")|(line[i]="(")|(line[i]=")")); i+:1]
       toks,: ,line[st+!i-st]]]]
  toks}

evalStep:{[toks;pos;names;vals]
  $[pos>=#toks; :(0.0;pos;"syntax_error"); ]
  tok:toks pos
  pos+:1
  $[tok~")"; :(0.0;pos;"syntax_error"); ]
  $[~tok~"(";
    [$[isNumber[tok]; :(`F$tok;pos;""); ]
     $[isIdent[tok];
       [k:(#names)-1
        while[k>=0;
          $[tok~names[k]; :(vals[k];pos;""); ]
          k-:1]
        :(0.0;pos;"unbound_variable")]; ]
     :(0.0;pos;"syntax_error")]; ]

  $[(pos>=#toks)|(toks[pos]~")"); :(0.0;pos;"syntax_error"); ]
  head:toks pos
  pos+:1

  $[head~"let";
    [$[pos>=#toks; :(0.0;pos;"syntax_error"); ]
     ident:toks pos
     pos+:1
     $[~isIdent[ident]; :(0.0;pos;"syntax_error"); ]
     r1:evalStep[toks;pos;names;vals]
     $[0<#r1[2]; :r1; ]
     r2:evalStep[toks;r1[1];names,,ident;vals,r1[0]]
     $[0<#r2[2]; :r2; ]
     pos:r2 1
     $[(pos>=#toks)|~(toks[pos]~")"); :(0.0;pos;"syntax_error"); ]
     :(r2 0; pos+1; "")]; ]

  $[head~"call";
    [$[pos>=#toks; :(0.0;pos;"syntax_error"); ]
     fnName:toks pos
     pos+:1
     $[~isIdent[fnName]; :(0.0;pos;"syntax_error"); ]
     args:0#0.0
     while[(pos<#toks)&~(toks[pos]~")");
       r1:evalStep[toks;pos;names;vals]
       $[0<#r1[2]; :r1; ]
       args,:r1 0
       pos:r1 1]
     $[(pos>=#toks)|~(toks[pos]~")"); :(0.0;pos;"syntax_error"); ]
     pos+:1
     expected:$[fnName~"abs";1;(fnName~"min")|(fnName~"max")|(fnName~"pow");2;fnName~"clamp";3;-1]
     $[expected<0; :(0.0;pos;"unknown_function"); ]
     $[(#args)~expected; ; :(0.0;pos;"arity_mismatch")]
     out:$[fnName~"abs"; $[args[0]<0;-args[0];args[0]];
           fnName~"min"; args[0]&args[1];
           fnName~"max"; args[0]|args[1];
           fnName~"pow";
             [$[((args[0]=0)&(args[1]<0))|((args[0]<0)&(args[1]~_args[1])~0);
                :(0.0;pos;"division_by_zero"); ]
              args[0]^args[1]];
           (args[0]|args[1])&args[2]]
     $[(out=0w)|(out=-0w)|(out~0n); :(0.0;pos;"division_by_zero"); ]
     :(out;pos;"")]; ]

  $[(head~"neg")|(head~"+")|(head~"-")|(head~"*")|(head~"/");
    [args:0#0.0
     while[(pos<#toks)&~(toks[pos]~")");
       r1:evalStep[toks;pos;names;vals]
       $[0<#r1[2]; :r1; ]
       args,:r1 0
       pos:r1 1]
     $[(pos>=#toks)|~(toks[pos]~")"); :(0.0;pos;"syntax_error"); ]
     pos+:1
     $[head~"neg";
       [$[(#args)=1; :(-args[0];pos;""); :(0.0;pos;"arity_mismatch")]]; ]
     $[(#args)=2; ; :(0.0;pos;"arity_mismatch")]
     a:args 0; b:args 1
     out:$[head~"+"; a+b;
           head~"-"; a-b;
           head~"*"; a*b;
           [$[b=0.0; :(0.0;pos;"division_by_zero"); ]
            a%b]]
     $[(out=0w)|(out=-0w)|(out~0n); :(0.0;pos;"division_by_zero"); ]
     :(out;pos;"")]; ]

  (0.0;pos;"syntax_error")}

trimStr:{[s]
  m:~(s=" ")|(s="\t")|(s="\r")
  idx:&m
  $[0=#idx; ""; s[idx[0]+!1+(*|idx)-idx[0]]]}

evaluateLines:{[raw]
  rawLines:"\n"\raw
  out:()
  i:0
  while[i<#rawLines;
    line:trimStr[rawLines i]
    $[(0<#line)&~("#"=line 0);
      [toks:tokenize[line]
       r:evalStep[toks;0;();0#0.0]
       $[0<#r[2]; out,: ,"error ",r[2];
         ~(r[1]=#toks); out,: ,"error syntax_error";
         out,: ,"ok ",formatFixed6[r 0]]]; ]
    i+:1]
  out}
