type lexer_state = {
  source : string;
  mutable position : int;
}

let is_digit character = character >= '0' && character <= '9'

let is_ident_start character =
  (character >= 'A' && character <= 'Z')
  || (character >= 'a' && character <= 'z')
  || character = '_'

let is_ident_continue character =
  is_ident_start character || is_digit character

let rec skip_trivia state =
  let length = String.length state.source in
  if state.position < length then
    match state.source.[state.position] with
    | ' ' | '\t' | '\r' | '\n' ->
        state.position <- state.position + 1;
        skip_trivia state
    | '#' ->
        while state.position < length && state.source.[state.position] <> '\n' do
          state.position <- state.position + 1
        done;
        skip_trivia state
    | _ -> ()

let next_token state =
  skip_trivia state;
  let length = String.length state.source in
  if state.position >= length then Code.EOF
  else
    let current = state.source.[state.position] in
    match current with
    | '(' -> state.position <- state.position + 1; Code.LPAREN
    | ')' -> state.position <- state.position + 1; Code.RPAREN
    | '+' -> state.position <- state.position + 1; Code.PLUS
    | '*' -> state.position <- state.position + 1; Code.STAR
    | '/' -> state.position <- state.position + 1; Code.SLASH
    | '-' when state.position + 1 >= length || not (is_digit state.source.[state.position + 1]) ->
        state.position <- state.position + 1;
        Code.MINUS
    | '-' | '0' .. '9' ->
        let start = state.position in
        if state.source.[state.position] = '-' then
          state.position <- state.position + 1;
        if state.position >= length || not (is_digit state.source.[state.position]) then
          failwith "invalid number";
        while state.position < length && is_digit state.source.[state.position] do
          state.position <- state.position + 1
        done;
        if state.position < length && state.source.[state.position] = '.' then begin
          state.position <- state.position + 1;
          if state.position >= length || not (is_digit state.source.[state.position]) then
            failwith "invalid fraction";
          while state.position < length && is_digit state.source.[state.position] do
            state.position <- state.position + 1
          done
        end;
        let lexeme = String.sub state.source start (state.position - start) in
        Code.NUMBER (float_of_string lexeme)
    | _ when is_ident_start current ->
        let start = state.position in
        state.position <- state.position + 1;
        while state.position < length && is_ident_continue state.source.[state.position] do
          state.position <- state.position + 1
        done;
        begin match String.sub state.source start (state.position - start) with
        | "let" -> Code.LET
        | "call" -> Code.CALL
        | "neg" -> Code.NEG
        | name -> Code.IDENT name
        end
    | _ -> failwith "unexpected character"

let parse_string source =
  let state = { source; position = 0 } in
  let lexbuf = Lexing.from_string "" in
  Code.program (fun _ -> next_token state) lexbuf

let assert_valid source =
  try
    ignore (parse_string source)
  with exn ->
    Printf.eprintf "expected valid parse for [%s], failed with %s\n" source (Printexc.to_string exn);
    exit 1

let assert_invalid source =
  let accepted =
    try
      ignore (parse_string source);
      true
    with _ -> false
  in
  if accepted then begin
    Printf.eprintf "expected invalid parse for [%s]\n" source;
    exit 1
  end

let () =
  let valid_cases = [
    "42";
    "-3.14";
    "letter";
    "(neg 7.5)";
    "(+ 1 (* 2 3))";
    "(let x 10 (let y (+ x 5) (/ y 3)))";
    "(call clamp (+ x 2) 0 100)";
  ] in
  let invalid_cases = [
    "()";
    "(+ 1 2";
    "(let 123 4 5)";
    "(neg 1 2)";
    "(call abs)";
    "1 2";
  ] in
  List.iter assert_valid valid_cases;
  List.iter assert_invalid invalid_cases;
  Printf.printf "status=pass parser=menhir valid=%d invalid=%d\n"
    (List.length valid_cases) (List.length invalid_cases)
