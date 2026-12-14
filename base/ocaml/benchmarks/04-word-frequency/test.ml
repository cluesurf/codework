let read_file_bytes path =
  let ic = open_in_bin path in
  let len = in_channel_length ic in
  let data = really_input_string ic len in
  close_in ic;
  data

let parse_int_default s default =
  try int_of_string s with Failure _ -> default

let () =
  if Array.length Sys.argv < 2 then begin
    prerr_endline "Usage: program <input_file> [top_n]";
    exit 1
  end;
  let file_path = Sys.argv.(1) in
  let top_n =
    if Array.length Sys.argv > 2 then
      max 0 (parse_int_default Sys.argv.(2) 10)
    else
      10
  in
  let data = read_file_bytes file_path in
  let top, total, unique = Code.word_frequencies data top_n in
  List.iter (fun (w, c) -> Printf.printf "%s %d\n" w c) top;
  Printf.printf "total %d unique %d\n" total unique
