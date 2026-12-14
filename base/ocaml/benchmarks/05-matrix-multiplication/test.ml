let read_file_bytes path =
  let ic = open_in_bin path in
  let len = in_channel_length ic in
  let data = really_input_string ic len in
  close_in ic;
  data

let is_ws = function
  | ' ' | '\t' | '\n' | '\r' -> true
  | _ -> false

let split_whitespace s =
  let len = String.length s in
  let tokens = ref [] in
  let i = ref 0 in
  while !i < len do
    while !i < len && is_ws (String.unsafe_get s !i) do
      incr i
    done;
    let start = !i in
    while !i < len && not (is_ws (String.unsafe_get s !i)) do
      incr i
    done;
    if !i > start then
      tokens := String.sub s start (!i - start) :: !tokens
  done;
  Array.of_list (List.rev !tokens)

let clean_zero x =
  if x = 0.0 || (x < 0.0 && x > -0.5e-6) then 0.0 else x

let () =
  if Array.length Sys.argv < 2 then begin
    prerr_endline "Usage: program <input_file>";
    exit 1
  end;
  let content = read_file_bytes Sys.argv.(1) in
  let tokens = split_whitespace content in
  if Array.length tokens < 1 then begin
    prerr_endline "Empty matrix file";
    exit 1
  end;
  let n = int_of_string tokens.(0) in
  if n < 1 then begin
    prerr_endline "Invalid matrix size";
    exit 1
  end;
  let count = n * n in
  if Array.length tokens < 1 + 2 * count then begin
    prerr_endline "Truncated matrix file";
    exit 1
  end;

  let a = Array.init count (fun i -> float_of_string tokens.(1 + i)) in
  let b = Array.init count (fun i -> float_of_string tokens.(1 + count + i)) in
  let c = Code.multiply_matrices n a b in
  let trace, sum, c00, cmid, clast = Code.matrix_stats n c in

  Printf.printf "size %d\n" n;
  Printf.printf "trace %.6f\n" (clean_zero trace);
  Printf.printf "sum %.6f\n" (clean_zero sum);
  Printf.printf "corners %.6f %.6f %.6f\n"
    (clean_zero c00)
    (clean_zero cmid)
    (clean_zero clast)
