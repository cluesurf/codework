is_ident =: 3 : 0
  if. 0 = # y do. 0 return. end.
  c =. a. i. y
  c0 =. 0 { c
  ok0 =. ((c0 >: 65) *. (c0 <: 90)) +. ((c0 >: 97) *. (c0 <: 122)) +. (c0 = 95)
  if. -. ok0 do. 0 return. end.
  r =. }. c
  *. / ((r >: 65) *. (r <: 90)) +. ((r >: 97) *. (r <: 122)) +. ((r >: 48) *. (r <: 57)) +. (r = 95)
)

is_digits =: 3 : 0
  if. 0 = # y do. 0 return. end.
  c =. a. i. y
  *. / (c >: 48) *. (c <: 57)
)

is_number_token =: 3 : 0
  if. 0 = # y do. 0 return. end.
  body =. y
  if. '-' = 0 { body do. body =. }. body end.
  dots =. I. body = '.'
  if. 0 = # dots do.
    is_digits body
  elseif. 1 = # dots do.
    d =. 0 { dots
    (is_digits d {. body) *. (is_digits (d + 1) }. body)
  else.
    0
  end.
)

parse_num =: 3 : 0
  s =. '_' (I. y = '-') } y
  0 ". s
)

format_fixed6 =: 3 : 0
  v =. y
  if. (| v) < 1e_12 do. v =. 0.0 end.
  raw =. ' ' -.~ 0j6 ": v
  raw =. '-' (I. raw = '_') } raw
  if. raw -: '-0.000000' do. '0.000000' else. raw end.
)

tokenize =: 3 : 0
  ws =. ' ' , 9 10 13 { a.
  toks =. 0 $ a:
  n =. # y
  i =. 0
  while. i < n do.
    ch =. i { y
    if. ch e. ws do.
      i =. i + 1
    elseif. ch e. '()' do.
      toks =. toks , < , ch
      i =. i + 1
    else.
      st =. i
      while. i < n do.
        c =. i { y
        if. (c e. ws) +. (c e. '()') do. break. end.
        i =. i + 1
      end.
      toks =. toks , < (st + i. i - st) { y
    end.
  end.
  toks
)

eval_step =: 3 : 0
  toks =. > 0 { y
  pos =. > 1 { y
  names =. > 2 { y
  vals =. > 3 { y
  if. pos >: # toks do. 0 ; pos ; 'syntax_error' return. end.
  tok =. > pos { toks
  pos =. pos + 1
  if. tok -: ')' do. 0 ; pos ; 'syntax_error' return. end.
  if. -. tok -: '(' do.
    if. is_number_token tok do. (parse_num tok) ; pos ; '' return. end.
    if. is_ident tok do.
      k =. (# names) - 1
      while. k >: 0 do.
        if. tok -: > k { names do. (k { vals) ; pos ; '' return. end.
        k =. k - 1
      end.
      0 ; pos ; 'unbound_variable' return.
    end.
    0 ; pos ; 'syntax_error' return.
  end.

  if. (pos >: # toks) +. (')' -: > pos { toks) do. 0 ; pos ; 'syntax_error' return. end.
  head =. > pos { toks
  pos =. pos + 1

  if. head -: 'let' do.
    if. pos >: # toks do. 0 ; pos ; 'syntax_error' return. end.
    ident =. > pos { toks
    pos =. pos + 1
    if. -. is_ident ident do. 0 ; pos ; 'syntax_error' return. end.
    r1 =. eval_step toks ; pos ; names ; vals
    if. 0 < # > 2 { r1 do. r1 return. end.
    r2 =. eval_step toks ; (> 1 { r1) ; (names , < ident) ; (vals , > 0 { r1)
    if. 0 < # > 2 { r2 do. r2 return. end.
    pos =. > 1 { r2
    if. (pos >: # toks) +. (-. ')' -: > pos { toks) do. 0 ; pos ; 'syntax_error' return. end.
    (> 0 { r2) ; (pos + 1) ; '' return.
  end.

  if. head -: 'call' do.
    if. pos >: # toks do. 0 ; pos ; 'syntax_error' return. end.
    fn_name =. > pos { toks
    pos =. pos + 1
    if. -. is_ident fn_name do. 0 ; pos ; 'syntax_error' return. end.
    args =. 0 $ 0.0
    while. (pos < # toks) *. (-. ')' -: > pos { toks) do.
      r1 =. eval_step toks ; pos ; names ; vals
      if. 0 < # > 2 { r1 do. r1 return. end.
      args =. args , > 0 { r1
      pos =. > 1 { r1
    end.
    if. (pos >: # toks) +. (-. ')' -: > pos { toks) do. 0 ; pos ; 'syntax_error' return. end.
    pos =. pos + 1
    expected =. _1
    if. fn_name -: 'abs' do. expected =. 1
    elseif. (fn_name -: 'min') +. (fn_name -: 'max') +. (fn_name -: 'pow') do. expected =. 2
    elseif. fn_name -: 'clamp' do. expected =. 3
    end.
    if. expected < 0 do. 0 ; pos ; 'unknown_function' return. end.
    if. (# args) ~: expected do. 0 ; pos ; 'arity_mismatch' return. end.
    if. fn_name -: 'abs' do. out =. | 0 { args
    elseif. fn_name -: 'min' do. out =. (0 { args) <. (1 { args)
    elseif. fn_name -: 'max' do. out =. (0 { args) >. (1 { args)
    elseif. fn_name -: 'pow' do.
      base =. 0 { args
      exp =. 1 { args
      if. ((base = 0) *. (exp < 0)) +. ((base < 0) *. (exp ~: <. exp)) do.
        0 ; pos ; 'division_by_zero' return.
      end.
      out =. base ^ exp
    else.
      out =. ((0 { args) >. (1 { args)) <. (2 { args)
    end.
    if. (out = _) +. (out = __) +. (out ~: out) do. 0 ; pos ; 'division_by_zero' return. end.
    out ; pos ; '' return.
  end.

  if. (head -: 'neg') +. (head -: '+') +. (head -: '-') +. (head -: '*') +. (head -: '/') do.
    args =. 0 $ 0.0
    while. (pos < # toks) *. (-. ')' -: > pos { toks) do.
      r1 =. eval_step toks ; pos ; names ; vals
      if. 0 < # > 2 { r1 do. r1 return. end.
      args =. args , > 0 { r1
      pos =. > 1 { r1
    end.
    if. (pos >: # toks) +. (-. ')' -: > pos { toks) do. 0 ; pos ; 'syntax_error' return. end.
    pos =. pos + 1
    if. head -: 'neg' do.
      if. 1 ~: # args do. 0 ; pos ; 'arity_mismatch' return. end.
      (- 0 { args) ; pos ; '' return.
    end.
    if. 2 ~: # args do. 0 ; pos ; 'arity_mismatch' return. end.
    a =. 0 { args
    b =. 1 { args
    if. head -: '+' do. out =. a + b
    elseif. head -: '-' do. out =. a - b
    elseif. head -: '*' do. out =. a * b
    else.
      if. b = 0 do. 0 ; pos ; 'division_by_zero' return. end.
      out =. a % b
    end.
    if. (out = _) +. (out = __) +. (out ~: out) do. 0 ; pos ; 'division_by_zero' return. end.
    out ; pos ; '' return.
  end.

  0 ; pos ; 'syntax_error'
)

trim_str =: 3 : 0
  ws =. ' ' , 9 13 { a.
  m =. -. y e. ws
  if. 0 = +/ m do. '' return. end.
  s =. m i. 1
  e =. (# y) - (|. m) i. 1
  (s + i. e - s) { y
)

evaluate_lines =: 3 : 0
  lf =. 10 { a.
  raw_lines =. <;._2 y , lf
  out =. 0 $ a:
  i =. 0
  while. i < # raw_lines do.
    line =. trim_str > i { raw_lines
    if. (0 < # line) *. ('#' ~: 0 { line) do.
      toks =. tokenize line
      r =. eval_step toks ; 0 ; (0 $ a:) ; (0 $ 0.0)
      err =. > 2 { r
      pos =. > 1 { r
      if. 0 < # err do.
        out =. out , < 'error ' , err
      elseif. pos ~: # toks do.
        out =. out , < 'error syntax_error'
      else.
        out =. out , < 'ok ' , format_fixed6 > 0 { r
      end.
    end.
    i =. i + 1
  end.
  out
)
