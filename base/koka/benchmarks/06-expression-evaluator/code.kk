import std/num/float64

pub type binop
  Add
  Sub
  Mul
  Div

pub type expr
  ENum(value : float64)
  EVar(name : string)
  ENeg(inner : expr)
  EBin(op : binop, left : expr, right : expr)
  ELet(name : string, value : expr, body : expr)
  ECall(name : string, args : list<expr>)

pub type eval-outcome<a>
  Ok(value : a)
  Err(tag : string)

fun is-ws(c : char) : bool
  c == ' ' || c == '\t' || c == '\n' || c == '\r'

fun is-ident(s : string) : bool
  match s.list
    Nil -> False
    Cons(c0, rest) ->
      val ok0 = (c0 >= 'A' && c0 <= 'Z') || (c0 >= 'a' && c0 <= 'z') || c0 == '_'
      if !ok0 then False
      else
        var valid := True
        rest.foreach fn(c)
          val ok = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_'
          if !ok then valid := False
        valid

fun parse-num(s : string) : div maybe<float64>
  var cur := s.list
  var neg := False
  var ok := True
  match cur
    Cons('-', rest) ->
      neg := True
      cur := rest
    _ -> ()
  var int-part := 0.0
  var has-int := False
  var done-int := False
  while { !done-int }
    match cur
      Cons(c, rest) | c >= '0' && c <= '9' ->
        has-int := True
        int-part := int-part * 10.0 + (c.int - 48).float64
        cur := rest
      _ -> done-int := True
  if !has-int then ok := False
  var frac-part := 0.0
  var frac-div := 1.0
  var has-frac := False
  var done-frac := False
  if ok then
    match cur
      Cons('.', rest) ->
        cur := rest
        while { !done-frac }
          match cur
            Cons(c, r2) | c >= '0' && c <= '9' ->
              has-frac := True
              frac-part := frac-part * 10.0 + (c.int - 48).float64
              frac-div := frac-div * 10.0
              cur := r2
            _ -> done-frac := True
        if !has-frac then ok := False
      _ -> ()
  if !ok then Nothing
  else match cur
    Nil ->
      val v = int-part + frac-part / frac-div
      Just(if neg then 0.0 - v else v)
    _ -> Nothing

pub fun tokenize(line : string) : list<string>
  var tokens : list<string> := Nil
  var cur : list<char> := Nil
  fun flush-cur()
    match cur
      Nil -> ()
      _ ->
        tokens := Cons(cur.reverse.string, tokens)
        cur := Nil
  line.list.foreach fn(c)
    if is-ws(c) then
      flush-cur()
    else if c == '(' then
      flush-cur()
      tokens := Cons("(", tokens)
    else if c == ')' then
      flush-cur()
      tokens := Cons(")", tokens)
    else
      cur := Cons(c, cur)
  flush-cur()
  tokens.reverse

pub fun parse-expr(tokens : list<string>) : div eval-outcome<(expr, list<string>)>
  match tokens
    Nil -> Err("syntax_error")
    Cons(")", _) -> Err("syntax_error")
    Cons("(", rest0) ->
      match rest0
        Nil -> Err("syntax_error")
        Cons(")", _) -> Err("syntax_error")
        Cons("let", rest1) ->
          match rest1
            Cons(vname, rest2) | is-ident(vname) ->
              match parse-expr(rest2)
                Err(tag) -> Err(tag)
                Ok((val-e, rest3)) ->
                  match parse-expr(rest3)
                    Err(tag) -> Err(tag)
                    Ok((body-e, rest4)) ->
                      match rest4
                        Cons(")", rest5) -> Ok((ELet(vname, val-e, body-e), rest5))
                        _ -> Err("syntax_error")
            _ -> Err("syntax_error")
        Cons("call", rest1) ->
          match rest1
            Cons(fname, rest2) | is-ident(fname) ->
              match parse-args(rest2, Nil)
                Err(tag) -> Err(tag)
                Ok((args, rest3)) -> Ok((ECall(fname, args), rest3))
            _ -> Err("syntax_error")
        Cons(head, rest1) ->
          if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" then
            match parse-args(rest1, Nil)
              Err(tag) -> Err(tag)
              Ok((args, rest2)) ->
                if head == "neg" then
                  match args
                    Cons(a, Nil) -> Ok((ENeg(a), rest2))
                    _ -> Err("arity_mismatch")
                else
                  match args
                    Cons(a, Cons(b, Nil)) ->
                      val op = if head == "+" then Add
                        else if head == "-" then Sub
                        else if head == "*" then Mul
                        else Div
                      Ok((EBin(op, a, b), rest2))
                    _ -> Err("arity_mismatch")
          else Err("syntax_error")
    Cons(tok, rest) ->
      match parse-num(tok)
        Just(v) -> Ok((ENum(v), rest))
        Nothing ->
          if is-ident(tok) then Ok((EVar(tok), rest))
          else Err("syntax_error")

fun parse-args(tokens : list<string>, acc : list<expr>) : div eval-outcome<(list<expr>, list<string>)>
  match tokens
    Nil -> Err("syntax_error")
    Cons(")", rest) -> Ok((acc.reverse, rest))
    _ ->
      match parse-expr(tokens)
        Err(tag) -> Err(tag)
        Ok((arg, rest)) -> parse-args(rest, Cons(arg, acc))

fun lookup-env(env : list<(string, float64)>, name : string) : maybe<float64>
  match env
    Nil -> Nothing
    Cons((k, v), rest) ->
      if k == name then Just(v)
      else lookup-env(rest, name)

fun eval-list(args : list<expr>, env : list<(string, float64)>) : div eval-outcome<list<float64>>
  match args
    Nil -> Ok(Nil)
    Cons(a, rest) ->
      match eval-expr(a, env)
        Err(tag) -> Err(tag)
        Ok(v) ->
          match eval-list(rest, env)
            Err(tag) -> Err(tag)
            Ok(vs) -> Ok(Cons(v, vs))

pub fun eval-expr(e : expr, env : list<(string, float64)>) : div eval-outcome<float64>
  match e
    ENum(v) -> Ok(v)
    EVar(name) ->
      match lookup-env(env, name)
        Just(v) -> Ok(v)
        Nothing -> Err("unbound_variable")
    ENeg(inner) ->
      match eval-expr(inner, env)
        Err(tag) -> Err(tag)
        Ok(v) -> Ok(0.0 - v)
    EBin(op, left, right) ->
      match eval-expr(left, env)
        Err(tag) -> Err(tag)
        Ok(l) ->
          match eval-expr(right, env)
            Err(tag) -> Err(tag)
            Ok(r) ->
              match op
                Add ->
                  val out = l + r
                  if is-finite(out) then Ok(out) else Err("division_by_zero")
                Sub ->
                  val out = l - r
                  if is-finite(out) then Ok(out) else Err("division_by_zero")
                Mul ->
                  val out = l * r
                  if is-finite(out) then Ok(out) else Err("division_by_zero")
                Div ->
                  if r == 0.0 then Err("division_by_zero")
                  else
                    val out = l / r
                    if is-finite(out) then Ok(out) else Err("division_by_zero")
    ELet(name, value, body) ->
      match eval-expr(value, env)
        Err(tag) -> Err(tag)
        Ok(v) -> eval-expr(body, Cons((name, v), env))
    ECall(name, args) ->
      val expected =
        if name == "abs" then 1
        else if name == "min" || name == "max" || name == "pow" then 2
        else if name == "clamp" then 3
        else -1
      if expected < 0 then Err("unknown_function")
      else if args.length != expected then Err("arity_mismatch")
      else
        match eval-list(args, env)
          Err(tag) -> Err(tag)
          Ok(vals) ->
            val out = match (name, vals)
              ("abs", Cons(x, Nil)) -> if x < 0.0 then 0.0 - x else x
              ("min", Cons(a, Cons(b, Nil))) -> if a < b then a else b
              ("max", Cons(a, Cons(b, Nil))) -> if a > b then a else b
              ("pow", Cons(a, Cons(b, Nil))) -> pow(a, b)
              ("clamp", Cons(x, Cons(lo, Cons(hi, Nil)))) ->
                val cl = if x < lo then lo else x
                if cl > hi then hi else cl
              _ -> 0.0
            if is-finite(out) then Ok(out) else Err("division_by_zero")

pub fun evaluate(line : string) : div eval-outcome<float64>
  val tokens = tokenize(line)
  match parse-expr(tokens)
    Err(tag) -> Err(tag)
    Ok((expr, remaining)) ->
      match remaining
        Cons(_, _) -> Err("syntax_error")
        Nil -> eval-expr(expr, Nil)
