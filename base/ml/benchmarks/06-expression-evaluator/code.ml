(* S-expression evaluator in classic ML (Poly/ML) *)
structure Code = struct
  exception EvalError of string

  datatype expr =
      Number of real
    | Variable of string
    | Negate of expr
    | Binary of char * expr * expr
    | Let of string * expr * expr
    | Call of string * expr list

  fun isIdentChar c =
    Char.isAlphaNum c orelse c = #"_"

  fun isIdent s =
    String.size s > 0 andalso
    let
      val c0 = String.sub (s, 0)
    in
      (Char.isAlpha c0 orelse c0 = #"_") andalso
      CharVector.all isIdentChar s
    end

  fun isDigits s =
    String.size s > 0 andalso CharVector.all Char.isDigit s

  fun isNumberToken s =
    let
      val body =
        if String.size s > 0 andalso String.sub (s, 0) = #"-" then
          String.extract (s, 1, NONE)
        else s
    in
      case String.fields (fn c => c = #".") body of
        [whole] => isDigits whole
      | [whole, frac] => isDigits whole andalso isDigits frac
      | _ => false
    end

  fun parseRealAscii s =
    let
      val smlStr = String.translate (fn #"-" => "~" | c => String.str c) s
    in
      case Real.fromString smlStr of
        SOME v => v
      | NONE => raise EvalError "syntax_error"
    end

  fun tokenize line =
    let
      val n = String.size line
      fun loop (i, acc) =
        if i >= n then rev acc
        else
          let val c = String.sub (line, i) in
            if Char.isSpace c then loop (i + 1, acc)
            else if c = #"(" orelse c = #")" then loop (i + 1, String.str c :: acc)
            else
              let
                fun scan j =
                  if j >= n then j
                  else
                    let val ch = String.sub (line, j) in
                      if Char.isSpace ch orelse ch = #"(" orelse ch = #")" then j
                      else scan (j + 1)
                    end
                val endIdx = scan i
              in
                loop (endIdx, String.substring (line, i, endIdx - i) :: acc)
              end
          end
    in
      loop (0, [])
    end

  fun parseExpr [] = raise EvalError "syntax_error"
    | parseExpr (")" :: _) = raise EvalError "syntax_error"
    | parseExpr ("(" :: rest) = parseList rest
    | parseExpr (tok :: rest) =
        if isNumberToken tok then (Number (parseRealAscii tok), rest)
        else if isIdent tok then (Variable tok, rest)
        else raise EvalError "syntax_error"

  and parseMany (")" :: rest, acc) = (rev acc, rest)
    | parseMany ([], _) = raise EvalError "syntax_error"
    | parseMany (tokens, acc) =
        let val (e, rest) = parseExpr tokens
        in parseMany (rest, e :: acc)
        end

  and parseList [] = raise EvalError "syntax_error"
    | parseList (")" :: _) = raise EvalError "syntax_error"
    | parseList ("let" :: name :: rest) =
        if not (isIdent name) then raise EvalError "syntax_error"
        else
          let
            val (valExpr, r1) = parseExpr rest
            val (bodyExpr, r2) = parseExpr r1
          in
            case r2 of
              ")" :: r3 => (Let (name, valExpr, bodyExpr), r3)
            | _ => raise EvalError "syntax_error"
          end
    | parseList ("let" :: _) = raise EvalError "syntax_error"
    | parseList ("call" :: name :: rest) =
        if not (isIdent name) then raise EvalError "syntax_error"
        else
          let val (args, r1) = parseMany (rest, [])
          in (Call (name, args), r1)
          end
    | parseList ("call" :: _) = raise EvalError "syntax_error"
    | parseList (head :: rest) =
        if head = "neg" orelse head = "+" orelse head = "-" orelse head = "*" orelse head = "/" then
          let val (args, r1) = parseMany (rest, []) in
            if head = "neg" then
              (case args of
                 [x] => (Negate x, r1)
               | _ => raise EvalError "arity_mismatch")
            else
              (case args of
                 [a, b] => (Binary (String.sub (head, 0), a, b), r1)
               | _ => raise EvalError "arity_mismatch")
          end
        else raise EvalError "syntax_error"

  fun lookup (_, []) = NONE
    | lookup (name, (k, v) :: rest) = if k = name then SOME v else lookup (name, rest)

  fun eval (Number v, _) = v
    | eval (Variable name, env) =
        (case lookup (name, env) of
           SOME v => v
         | NONE => raise EvalError "unbound_variable")
    | eval (Negate inner, env) = ~(eval (inner, env))
    | eval (Binary (opChar, left, right), env) =
        let
          val lhs = eval (left, env)
          val rhs = eval (right, env)
          val out =
            case opChar of
              #"+" => lhs + rhs
            | #"-" => lhs - rhs
            | #"*" => lhs * rhs
            | #"/" =>
                if Real.== (rhs, 0.0) then raise EvalError "division_by_zero"
                else lhs / rhs
            | _ => raise EvalError "syntax_error"
        in
          if Real.isFinite out then out else raise EvalError "division_by_zero"
        end
    | eval (Let (name, valueExpr, bodyExpr), env) =
        let val bound = eval (valueExpr, env)
        in eval (bodyExpr, (name, bound) :: env)
        end
    | eval (Call (fnName, args), env) =
        let
          val expected =
            case fnName of
              "abs" => 1
            | "min" => 2
            | "max" => 2
            | "pow" => 2
            | "clamp" => 3
            | _ => raise EvalError "unknown_function"
          val () = if length args <> expected then raise EvalError "arity_mismatch" else ()
          val vals = map (fn a => eval (a, env)) args
          val out =
            case (fnName, vals) of
              ("abs", [x]) => Real.abs x
            | ("min", [a, b]) => Real.min (a, b)
            | ("max", [a, b]) => Real.max (a, b)
            | ("pow", [a, b]) => Math.pow (a, b)
            | ("clamp", [x, lo, hi]) => Real.min (Real.max (x, lo), hi)
            | _ => raise EvalError "unknown_function"
        in
          if Real.isFinite out then out else raise EvalError "division_by_zero"
        end

  fun formatReal6 v =
    let
      val clean = if Real.abs v < 1e~12 then 0.0 else v
      val raw = Real.fmt (StringCvt.FIX (SOME 6)) clean
      val text = String.translate (fn #"~" => "-" | c => String.str c) raw
    in
      if text = "-0.000000" then "0.000000" else text
    end

  fun trim s =
    let
      val ss = Substring.full s
      val ss1 = Substring.dropl Char.isSpace ss
      val ss2 = Substring.dropr Char.isSpace ss1
    in
      Substring.string ss2
    end

  fun evaluateLines content =
    let
      val rawLines = String.fields (fn c => c = #"\n") content
      fun process ([], acc) = rev acc
        | process (raw :: rest, acc) =
            let val line = trim raw in
              if String.size line = 0 orelse String.sub (line, 0) = #"#" then
                process (rest, acc)
              else
                let
                  val result =
                    (let
                       val tokens = tokenize line
                       val (ast, leftover) = parseExpr tokens
                       val () = if null leftover then () else raise EvalError "syntax_error"
                       val value = eval (ast, [])
                     in
                       "ok " ^ formatReal6 value
                     end)
                    handle EvalError kind => "error " ^ kind
                         | _ => "error syntax_error"
                in
                  process (rest, result :: acc)
                end
            end
    in
      process (rawLines, [])
    end
end
