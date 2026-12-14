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
        match Code.evaluate line with
        | Error err -> Printf.printf "error %s\n" (Code.error_tag err)
        | Ok val_ -> Printf.printf "ok %.6f\n" (clean_zero val_)
      end)
    lines
