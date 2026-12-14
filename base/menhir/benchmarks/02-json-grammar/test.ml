type lexer_state = {
  source : string;
  mutable position : int;
}

let is_digit character = character >= '0' && character <= '9'

let is_hex character =
  is_digit character
  || (character >= 'a' && character <= 'f')
  || (character >= 'A' && character <= 'F')

let is_alnum character =
  is_digit character
  || (character >= 'a' && character <= 'z')
  || (character >= 'A' && character <= 'Z')

let rec skip_whitespace state =
  let length = String.length state.source in
  if state.position < length then
    match state.source.[state.position] with
    | ' ' | '\t' | '\r' | '\n' ->
        state.position <- state.position + 1;
        skip_whitespace state
    | _ -> ()

let read_string state =
  let length = String.length state.source in
  state.position <- state.position + 1;
  let start = state.position in
  let finished = ref false in
  while state.position < length && not !finished do
    let current = state.source.[state.position] in
    if Char.code current < 0x20 then failwith "unescaped control character";
    if current = '"' then
      finished := true
    else if current = '\\' then begin
      state.position <- state.position + 1;
      if state.position >= length then failwith "unterminated escape";
      match state.source.[state.position] with
      | '"' | '\\' | '/' | 'b' | 'f' | 'n' | 'r' | 't' ->
          state.position <- state.position + 1
      | 'u' ->
          if state.position + 4 >= length then failwith "short unicode escape";
          for offset = 1 to 4 do
            if not (is_hex state.source.[state.position + offset]) then
              failwith "invalid hex digit"
          done;
          state.position <- state.position + 5
      | _ -> failwith "invalid escape"
    end else
      state.position <- state.position + 1
  done;
  if not !finished then failwith "unterminated string";
  let value = String.sub state.source start (state.position - start) in
  state.position <- state.position + 1;
  Code.STRING value

let read_number state =
  let length = String.length state.source in
  let start = state.position in
  if state.source.[state.position] = '-' then
    state.position <- state.position + 1;
  if state.position >= length then failwith "invalid number";
  if state.source.[state.position] = '0' then begin
    state.position <- state.position + 1;
    if state.position < length && is_digit state.source.[state.position] then
      failwith "leading zero"
  end else if state.source.[state.position] >= '1' && state.source.[state.position] <= '9' then begin
    while state.position < length && is_digit state.source.[state.position] do
      state.position <- state.position + 1
    done
  end else
    failwith "invalid integer";
  if state.position < length && state.source.[state.position] = '.' then begin
    state.position <- state.position + 1;
    if state.position >= length || not (is_digit state.source.[state.position]) then
      failwith "invalid fraction";
    while state.position < length && is_digit state.source.[state.position] do
      state.position <- state.position + 1
    done
  end;
  if state.position < length && (state.source.[state.position] = 'e' || state.source.[state.position] = 'E') then begin
    state.position <- state.position + 1;
    if state.position < length && (state.source.[state.position] = '+' || state.source.[state.position] = '-') then
      state.position <- state.position + 1;
    if state.position >= length || not (is_digit state.source.[state.position]) then
      failwith "invalid exponent";
    while state.position < length && is_digit state.source.[state.position] do
      state.position <- state.position + 1
    done
  end;
  let lexeme = String.sub state.source start (state.position - start) in
  Code.NUMBER (float_of_string lexeme)

let matches_keyword state keyword =
  let length = String.length state.source in
  let keyword_length = String.length keyword in
  state.position + keyword_length <= length
  && String.sub state.source state.position keyword_length = keyword
  && (state.position + keyword_length = length || not (is_alnum state.source.[state.position + keyword_length]))

let next_token state =
  skip_whitespace state;
  let length = String.length state.source in
  if state.position >= length then Code.EOF
  else
    match state.source.[state.position] with
    | '{' -> state.position <- state.position + 1; Code.LBRACE
    | '}' -> state.position <- state.position + 1; Code.RBRACE
    | '[' -> state.position <- state.position + 1; Code.LBRACKET
    | ']' -> state.position <- state.position + 1; Code.RBRACKET
    | ':' -> state.position <- state.position + 1; Code.COLON
    | ',' -> state.position <- state.position + 1; Code.COMMA
    | '"' -> read_string state
    | '-' | '0' .. '9' -> read_number state
    | _ when matches_keyword state "true" -> state.position <- state.position + 4; Code.TRUE
    | _ when matches_keyword state "false" -> state.position <- state.position + 5; Code.FALSE
    | _ when matches_keyword state "null" -> state.position <- state.position + 4; Code.NULL
    | _ -> failwith "unexpected token"

let parse_string source =
  let state = { source; position = 0 } in
  let lexbuf = Lexing.from_string "" in
  Code.document (fun _ -> next_token state) lexbuf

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
    "{}";
    "[]";
    "\"hello\\n\\u0041\"";
    "{\"language\":\"rust\",\"version\":1,\"passed\":true,\"error\":null,\"timings\":[12.5,-0.25e+2,0]}";
  ] in
  let invalid_cases = [
    "{\"a\": 1,}";
    "{a: 1}";
    "[01]";
    "\"\\x41\"";
    "[1, 2";
    "true false";
  ] in
  List.iter assert_valid valid_cases;
  List.iter assert_invalid invalid_cases;
  Printf.printf "status=pass parser=menhir valid=%d invalid=%d\n"
    (List.length valid_cases) (List.length invalid_cases)
