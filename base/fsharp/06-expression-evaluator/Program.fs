open System
open System.Collections.Generic
open System.Globalization
open System.IO
open System.Text

exception EvalError of string

type Expr =
    | NumExpr of float
    | VarExpr of string
    | NegExpr of Expr
    | BinExpr of string * Expr * Expr
    | LetExpr of string * Expr * Expr
    | CallExpr of string * Expr list

let tokenize (line: string) : string[] =
    let tokens = ResizeArray<string>()
    let len = line.Length
    let mutable i = 0
    while i < len do
        let ch = line.[i]
        if Char.IsWhiteSpace(ch) then
            i <- i + 1
        elif ch = '(' || ch = ')' then
            tokens.Add(if ch = '(' then "(" else ")")
            i <- i + 1
        else
            let start = i
            while i < len && not (Char.IsWhiteSpace(line.[i])) && line.[i] <> '(' && line.[i] <> ')' do
                i <- i + 1
            tokens.Add(line.Substring(start, i - start))
    tokens.ToArray()

let isIdent (token: string) : bool =
    if token.Length = 0 then
        false
    else
        let c0 = token.[0]
        if not ((c0 >= 'A' && c0 <= 'Z') || (c0 >= 'a' && c0 <= 'z') || c0 = '_') then
            false
        else
            let mutable ok = true
            let mutable i = 1
            while ok && i < token.Length do
                let c = token.[i]
                if not ((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c = '_') then
                    ok <- false
                i <- i + 1
            ok

let isNumberToken (token: string) : bool =
    let len = token.Length
    if len = 0 then
        false
    else
        let mutable i = 0
        if token.[i] = '-' then
            i <- i + 1
        if i >= len then
            false
        else
            let intStart = i
            while i < len && token.[i] >= '0' && token.[i] <= '9' do
                i <- i + 1
            if i = intStart then
                false
            elif i = len then
                true
            elif token.[i] <> '.' then
                false
            else
                i <- i + 1
                let fracStart = i
                while i < len && token.[i] >= '0' && token.[i] <= '9' do
                    i <- i + 1
                i > fracStart && i = len

let parseLine (tokens: string[]) : Expr =
    let mutable pos = 0

    let rec parseExpr () : Expr =
        if pos >= tokens.Length then
            raise (EvalError "syntax_error")
        let tok = tokens.[pos]
        pos <- pos + 1
        if tok = ")" then
            raise (EvalError "syntax_error")
        elif tok <> "(" then
            if isNumberToken tok then
                NumExpr(Double.Parse(tok, CultureInfo.InvariantCulture))
            elif isIdent tok then
                VarExpr tok
            else
                raise (EvalError "syntax_error")
        else
            if pos >= tokens.Length || tokens.[pos] = ")" then
                raise (EvalError "syntax_error")
            let head = tokens.[pos]
            pos <- pos + 1
            match head with
            | "let" ->
                if pos >= tokens.Length then
                    raise (EvalError "syntax_error")
                let name = tokens.[pos]
                pos <- pos + 1
                if not (isIdent name) then
                    raise (EvalError "syntax_error")
                let valueExpr = parseExpr ()
                let bodyExpr = parseExpr ()
                if pos >= tokens.Length || tokens.[pos] <> ")" then
                    raise (EvalError "syntax_error")
                pos <- pos + 1
                LetExpr(name, valueExpr, bodyExpr)
            | "call" ->
                if pos >= tokens.Length then
                    raise (EvalError "syntax_error")
                let name = tokens.[pos]
                pos <- pos + 1
                if not (isIdent name) then
                    raise (EvalError "syntax_error")
                let args = ResizeArray<Expr>()
                while pos < tokens.Length && tokens.[pos] <> ")" do
                    args.Add(parseExpr ())
                if pos >= tokens.Length || tokens.[pos] <> ")" then
                    raise (EvalError "syntax_error")
                pos <- pos + 1
                CallExpr(name, List.ofSeq args)
            | "neg" | "+" | "-" | "*" | "/" ->
                let args = ResizeArray<Expr>()
                while pos < tokens.Length && tokens.[pos] <> ")" do
                    args.Add(parseExpr ())
                if pos >= tokens.Length || tokens.[pos] <> ")" then
                    raise (EvalError "syntax_error")
                pos <- pos + 1
                if head = "neg" then
                    if args.Count <> 1 then
                        raise (EvalError "arity_mismatch")
                    NegExpr(args.[0])
                else
                    if args.Count <> 2 then
                        raise (EvalError "arity_mismatch")
                    BinExpr(head, args.[0], args.[1])
            | _ ->
                raise (EvalError "syntax_error")

    let expr = parseExpr ()
    if pos <> tokens.Length then
        raise (EvalError "syntax_error")
    expr

let rec evalExpr (env: Map<string, float>) (expr: Expr) : float =
    match expr with
    | NumExpr value -> value
    | VarExpr name ->
        match Map.tryFind name env with
        | Some v -> v
        | None -> raise (EvalError "unbound_variable")
    | NegExpr inner -> -(evalExpr env inner)
    | BinExpr(op, left, right) ->
        let l = evalExpr env left
        let r = evalExpr env right
        let res =
            match op with
            | "+" -> l + r
            | "-" -> l - r
            | "*" -> l * r
            | "/" ->
                if r = 0.0 then raise (EvalError "division_by_zero")
                l / r
            | _ -> raise (EvalError "syntax_error")
        if not (Double.IsFinite res) then
            raise (EvalError "division_by_zero")
        res
    | LetExpr(name, valueExpr, bodyExpr) ->
        let value = evalExpr env valueExpr
        let childEnv = Map.add name value env
        evalExpr childEnv bodyExpr
    | CallExpr(name, args) ->
        let expectedArity =
            match name with
            | "abs" -> 1
            | "min" | "max" | "pow" -> 2
            | "clamp" -> 3
            | _ -> raise (EvalError "unknown_function")
        if args.Length <> expectedArity then
            raise (EvalError "arity_mismatch")
        let vals = args |> List.map (evalExpr env)
        let res =
            match name, vals with
            | "abs", [ x ] -> abs x
            | "min", [ a; b ] -> Math.Min(a, b)
            | "max", [ a; b ] -> Math.Max(a, b)
            | "pow", [ a; b ] -> Math.Pow(a, b)
            | "clamp", [ x; lo; hi ] -> Math.Min(Math.Max(x, lo), hi)
            | _ -> raise (EvalError "unknown_function")
        if not (Double.IsFinite res) then
            raise (EvalError "division_by_zero")
        res

[<EntryPoint>]
let main argv =
    if argv.Length < 1 then
        Console.Error.WriteLine("Usage: program <input_file>")
        1
    else
        let lines = File.ReadAllLines(argv.[0], Encoding.UTF8)
        let sb = StringBuilder()
        let mutable first = true

        for raw in lines do
            let line = raw.Trim()
            if line.Length > 0 && line.[0] <> '#' then
                if not first then
                    sb.Append('\n') |> ignore
                first <- false
                try
                    let expr = line |> tokenize |> parseLine
                    let value = evalExpr Map.empty expr
                    let normalized = if abs value < 1e-12 then 0.0 else value
                    sb.Append("ok ").Append(normalized.ToString("F6", CultureInfo.InvariantCulture)) |> ignore
                with
                | EvalError code -> sb.Append("error ").Append(code) |> ignore
                | _ -> sb.Append("error syntax_error") |> ignore

        Console.WriteLine(sb.ToString())
        0
