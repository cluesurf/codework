type bin_op = Add | Sub | Mul | Div

type expr =
  | Num of float
  | Var of string
  | Neg of expr
  | Bin of bin_op * expr * expr
  | Let of string * expr * expr
  | Call of string * expr list

type eval_error =
  | Syntax_error
  | Unbound_variable
  | Unknown_function
  | Arity_mismatch
  | Division_by_zero

let error_tag = function
  | Syntax_error -> "syntax_error"
  | Unbound_variable -> "unbound_variable"
  | Unknown_function -> "unknown_function"
  | Arity_mismatch -> "arity_mismatch"
  | Division_by_zero -> "division_by_zero"

let is_ws = function
  | ' ' | '\t' | '\n' | '\r' -> true
  | _ -> false

let trim_ascii s =
  let len = String.length s in
  let i = ref 0 in
  while !i < len && is_ws (String.unsafe_get s !i) do
    incr i
  done;
  let j = ref len in
  while !j > !i && is_ws (String.unsafe_get s (!j - 1)) do
    decr j
  done;
  String.sub s !i (!j - !i)

let tokenize line =
  let len = String.length line in
  let tokens = ref [] in
  let i = ref 0 in
  while !i < len do
    let c = String.unsafe_get line !i in
    if is_ws c then
      incr i
    else if c = '(' then begin
      tokens := "(" :: !tokens;
      incr i
    end else if c = ')' then begin
      tokens := ")" :: !tokens;
      incr i
    end else begin
      let start = !i in
      while
        !i < len
        &&
        let ch = String.unsafe_get line !i in
        (not (is_ws ch)) && ch <> '(' && ch <> ')'
      do
        incr i
      done;
      tokens := String.sub line start (!i - start) :: !tokens
    end
  done;
  Array.of_list (List.rev !tokens)

let is_ascii_alpha c = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z')
let is_ascii_digit c = c >= '0' && c <= '9'

let is_ident s =
  let len = String.length s in
  if len = 0 then false
  else
    let c0 = String.unsafe_get s 0 in
    if not (is_ascii_alpha c0 || c0 = '_') then false
    else
      let ok = ref true in
      for i = 1 to len - 1 do
        let c = String.unsafe_get s i in
        if not (is_ascii_alpha c || is_ascii_digit c || c = '_') then ok := false
      done;
      !ok

let is_number tok =
  let len = String.length tok in
  if len = 0 then false
  else
    let start = if String.unsafe_get tok 0 = '-' then 1 else 0 in
    if start >= len then false
    else
      match String.index_from_opt tok start '.' with
      | None ->
          let ok = ref true in
          for i = start to len - 1 do
            if not (is_ascii_digit (String.unsafe_get tok i)) then ok := false
          done;
          !ok
      | Some dot ->
          if dot = start || dot = len - 1 then false
          else
            let ok = ref true in
            for i = start to dot - 1 do
              if not (is_ascii_digit (String.unsafe_get tok i)) then ok := false
            done;
            for i = dot + 1 to len - 1 do
              if not (is_ascii_digit (String.unsafe_get tok i)) then ok := false
            done;
            !ok

let rec parse_expr tokens pos =
  let len = Array.length tokens in
  if pos >= len then Error Syntax_error
  else
    let tok = tokens.(pos) in
    let pos = pos + 1 in
    if tok = ")" then Error Syntax_error
    else if tok <> "(" then begin
      if is_number tok then
        match float_of_string_opt tok with
        | Some v -> Ok (Num v, pos)
        | None -> Error Syntax_error
      else if is_ident tok then Ok (Var tok, pos)
      else Error Syntax_error
    end else if pos >= len || tokens.(pos) = ")" then
      Error Syntax_error
    else
      let head = tokens.(pos) in
      let pos = pos + 1 in
      match head with
      | "let" ->
          if pos >= len then Error Syntax_error
          else
            let name = tokens.(pos) in
            if not (is_ident name) then Error Syntax_error
            else
              (match parse_expr tokens (pos + 1) with
              | Error e -> Error e
              | Ok (val_expr, pos1) -> (
                  match parse_expr tokens pos1 with
                  | Error e -> Error e
                  | Ok (body_expr, pos2) ->
                      if pos2 >= len || tokens.(pos2) <> ")" then Error Syntax_error
                      else Ok (Let (name, val_expr, body_expr), pos2 + 1)))
      | "call" ->
          if pos >= len then Error Syntax_error
          else
            let name = tokens.(pos) in
            if not (is_ident name) then Error Syntax_error
            else
              (match parse_list tokens (pos + 1) [] with
              | Error e -> Error e
              | Ok (args, pos1) -> Ok (Call (name, args), pos1))
      | "neg" | "+" | "-" | "*" | "/" -> (
          match parse_list tokens pos [] with
          | Error e -> Error e
          | Ok (args, pos1) -> (
              match head, args with
              | "neg", [a] -> Ok (Neg a, pos1)
              | "neg", _ -> Error Arity_mismatch
              | "+", [a; b] -> Ok (Bin (Add, a, b), pos1)
              | "-", [a; b] -> Ok (Bin (Sub, a, b), pos1)
              | "*", [a; b] -> Ok (Bin (Mul, a, b), pos1)
              | "/", [a; b] -> Ok (Bin (Div, a, b), pos1)
              | _ -> Error Arity_mismatch))
      | _ -> Error Syntax_error

and parse_list tokens pos acc =
  let len = Array.length tokens in
  if pos >= len then Error Syntax_error
  else if tokens.(pos) = ")" then Ok (List.rev acc, pos + 1)
  else
    match parse_expr tokens pos with
    | Error e -> Error e
    | Ok (e, next_pos) -> parse_list tokens next_pos (e :: acc)

let parse_line line =
  let tokens = tokenize line in
  match parse_expr tokens 0 with
  | Error e -> Error e
  | Ok (expr, pos) ->
      if pos <> Array.length tokens then Error Syntax_error
      else Ok expr

let is_finite x =
  match classify_float x with
  | FP_nan | FP_infinite -> false
  | _ -> true

let rec eval_expr env = function
  | Num v -> Ok v
  | Var name -> (
      match List.assoc_opt name env with
      | Some v -> Ok v
      | None -> Error Unbound_variable)
  | Neg inner -> (
      match eval_expr env inner with
      | Error e -> Error e
      | Ok v ->
          let out = -.v in
          if is_finite out then Ok out else Error Division_by_zero)
  | Bin (op, l_expr, r_expr) -> (
      match eval_expr env l_expr with
      | Error e -> Error e
      | Ok l -> (
          match eval_expr env r_expr with
          | Error e -> Error e
          | Ok r -> (
              let res =
                match op with
                | Add -> Ok (l +. r)
                | Sub -> Ok (l -. r)
                | Mul -> Ok (l *. r)
                | Div -> if r = 0.0 then Error Division_by_zero else Ok (l /. r)
              in
              match res with
              | Error e -> Error e
              | Ok out -> if is_finite out then Ok out else Error Division_by_zero)))
  | Let (name, val_expr, body_expr) -> (
      match eval_expr env val_expr with
      | Error e -> Error e
      | Ok v -> eval_expr ((name, v) :: env) body_expr)
  | Call (name, args) -> (
      let expected =
        match name with
        | "abs" -> Ok 1
        | "min" | "max" | "pow" -> Ok 2
        | "clamp" -> Ok 3
        | _ -> Error Unknown_function
      in
      match expected with
      | Error e -> Error e
      | Ok n ->
          if List.length args <> n then Error Arity_mismatch
          else
            let rec eval_all acc = function
              | [] -> Ok (List.rev acc)
              | a :: rest -> (
                  match eval_expr env a with
                  | Error e -> Error e
                  | Ok v -> eval_all (v :: acc) rest)
            in
            (match eval_all [] args with
            | Error e -> Error e
            | Ok vals ->
                let out =
                  match name, vals with
                  | "abs", [x] -> abs_float x
                  | "min", [a; b] -> min a b
                  | "max", [a; b] -> max a b
                  | "pow", [a; b] -> a ** b
                  | "clamp", [x; lo; hi] -> min (max x lo) hi
                  | _ -> 0.0
                in
                if is_finite out then Ok out else Error Division_by_zero))

let clean_zero x =
  if abs_float x < 1e-12 || (x < 0.0 && x > -0.5e-6) then 0.0 else x

let read_file_bytes path =
  let ic = open_in_bin path in
  let len = in_channel_length ic in
  let data = really_input_string ic len in
  close_in ic;
  data

let () =
  if Array.length Sys.argv < 2 then begin
    prerr_endline "Usage: program <input_file>";
    exit 1
  end;
  let content = read_file_bytes Sys.argv.(1) in
  let lines = String.split_on_char '\n' content in
  List.iter
    (fun raw ->
      let line = trim_ascii raw in
      if String.length line > 0 && String.unsafe_get line 0 <> '#' then begin
        match parse_line line with
        | Error err -> Printf.printf "error %s\n" (error_tag err)
        | Ok expr -> (
            match eval_expr [] expr with
            | Error err -> Printf.printf "error %s\n" (error_tag err)
            | Ok val_ -> Printf.printf "ok %.6f\n" (clean_zero val_))
      end)
    lines
