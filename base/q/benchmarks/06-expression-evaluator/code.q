/ S-expression evaluator in Kx Systems q
isIdent:{[tok]
  if[0=count tok; :0b];
  c:"i"$tok;
  c0:c 0;
  ok0:((c0>=65) and c0<=90) or ((c0>=97) and c0<=122) or c0=95;
  if[not ok0; :0b];
  r:1_c;
  all ((r>=65) and r<=90) or ((r>=97) and r<=122) or ((r>=48) and r<=57) or r=95}

isDigits:{[s]
  if[0=count s; :0b];
  c:"i"$s;
  all (c>=48) and c<=57}

isNumber:{[tok]
  if[0=count tok; :0b];
  body:$["-"=tok 0; 1_tok; tok];
  dots:where body=".";
  if[0=count dots; :isDigits body];
  if[1<count dots; :0b];
  d:dots 0;
  (isDigits d#body) and isDigits (d+1)_body}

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

isFinite:{[v]
  not (v=0w) or (v=-0w) or null v}

tokenize:{[line]
  toks:();
  n:count line;
  i:0;
  while[i<n;
    ch:line i;
    $[ch in " \t\r\n"; i+:1;
      ch in "()"; [toks,:enlist enlist ch; i+:1];
      [st:i;
       while[(i<n) and not (line i) in " \t\r\n()"; i+:1];
       toks,:enlist line[st+til i-st]]]];
  toks}

evalStep:{[toks;pos;env]
  if[pos>=count toks; :(0f;pos;"syntax_error")];
  tok:toks pos;
  pos+:1;
  if[tok~")"; :(0f;pos;"syntax_error")];
  if[not tok~"(";
    if[isNumber tok; :("F"$tok;pos;"")];
    if[isIdent tok;
      sym:`$tok;
      if[sym in key env; :(env sym;pos;"")];
      :(0f;pos;"unbound_variable")];
    :(0f;pos;"syntax_error")];

  if[(pos>=count toks) or (toks pos)~")"; :(0f;pos;"syntax_error")];
  head:toks pos;
  pos+:1;

  if[head~"let";
    if[pos>=count toks; :(0f;pos;"syntax_error")];
    ident:toks pos;
    pos+:1;
    if[not isIdent ident; :(0f;pos;"syntax_error")];
    r1:evalStep[toks;pos;env];
    if[0<count r1 2; :r1];
    childEnv:env,(enlist `$ident)!enlist r1 0;
    r2:evalStep[toks;r1 1;childEnv];
    if[0<count r2 2; :r2];
    pos:r2 1;
    if[(pos>=count toks) or not (toks pos)~")"; :(0f;pos;"syntax_error")];
    :(r2 0; pos+1; "")];

  if[head~"call";
    if[pos>=count toks; :(0f;pos;"syntax_error")];
    fnName:toks pos;
    pos+:1;
    if[not isIdent fnName; :(0f;pos;"syntax_error")];
    args:`float$();
    while[(pos<count toks) and not (toks pos)~")";
      r1:evalStep[toks;pos;env];
      if[0<count r1 2; :r1];
      args,:r1 0;
      pos:r1 1];
    if[(pos>=count toks) or not (toks pos)~")"; :(0f;pos;"syntax_error")];
    pos+:1;
    expected:$[fnName~"abs";1;(fnName~"min") or (fnName~"max") or fnName~"pow";2;fnName~"clamp";3;-1];
    if[expected<0; :(0f;pos;"unknown_function")];
    if[(count args)<>expected; :(0f;pos;"arity_mismatch")];
    out:$[fnName~"abs"; abs args 0;
          fnName~"min"; args[0]&args 1;
          fnName~"max"; args[0]|args 1;
          fnName~"pow";
            [if[((args[0]=0f) and args[1]<0f) or ((args[0]<0f) and args[1]<>floor args 1);
               :(0f;pos;"division_by_zero")];
             args[0] xexp args 1];
          (args[0]|args 1)&args 2];
    if[not isFinite out; :(0f;pos;"division_by_zero")];
    :(out;pos;"")];

  if[(head~"neg") or (head~"+") or (head~"-") or (head~"*") or head~"/";
    args:`float$();
    while[(pos<count toks) and not (toks pos)~")";
      r1:evalStep[toks;pos;env];
      if[0<count r1 2; :r1];
      args,:r1 0;
      pos:r1 1];
    if[(pos>=count toks) or not (toks pos)~")"; :(0f;pos;"syntax_error")];
    pos+:1;
    if[head~"neg";
      if[1<>count args; :(0f;pos;"arity_mismatch")];
      :(neg args 0;pos;"")];
    if[2<>count args; :(0f;pos;"arity_mismatch")];
    a:args 0;
    b:args 1;
    out:$[head~"+"; a+b;
          head~"-"; a-b;
          head~"*"; a*b;
          [if[b=0f; :(0f;pos;"division_by_zero")]; a%b]];
    if[not isFinite out; :(0f;pos;"division_by_zero")];
    :(out;pos;"")];

  (0f;pos;"syntax_error")}

trimStr:{[s]
  idx:where not s in " \t\r";
  $[0=count idx; ""; s[(first idx)+til 1+(last idx)-first idx]]}

evaluateLines:{[raw]
  rawLines:"\n" vs raw;
  emptyEnv:(`symbol$())!`float$();
  out:();
  i:0;
  while[i<count rawLines;
    line:trimStr rawLines i;
    if[(0<count line) and not "#"=line 0;
      toks:tokenize line;
      r:evalStep[toks;0;emptyEnv];
      $[0<count r 2; out,:enlist "error ",r 2;
        (r 1)<>count toks; out,:enlist "error syntax_error";
        out,:enlist "ok ",formatFixed6 r 0]];
    i+:1];
  out}
