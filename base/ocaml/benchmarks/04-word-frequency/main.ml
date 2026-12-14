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
  let len = String.length data in
  let counts : (string, int) Hashtbl.t = Hashtbl.create 1024 in
  let word_buf = Buffer.create 64 in
  let total = ref 0 in

  let flush_word () =
    if Buffer.length word_buf > 0 then begin
      let w = Buffer.contents word_buf in
      Buffer.clear word_buf;
      let prev = try Hashtbl.find counts w with Not_found -> 0 in
      Hashtbl.replace counts w (prev + 1);
      incr total
    end
  in

  for i = 0 to len - 1 do
    let c = String.unsafe_get data i in
    if c >= 'A' && c <= 'Z' then
      Buffer.add_char word_buf (Char.chr (Char.code c + 32))
    else if c >= 'a' && c <= 'z' then
      Buffer.add_char word_buf c
    else
      flush_word ()
  done;
  flush_word ();

  let unique = Hashtbl.length counts in
  let entries = Hashtbl.fold (fun w c acc -> (w, c) :: acc) counts [] in
  let sorted =
    List.sort
      (fun (w1, c1) (w2, c2) ->
        let cmp = compare c2 c1 in
        if cmp <> 0 then cmp else String.compare w1 w2)
      entries
  in
  let rec print_top remaining = function
    | [] -> ()
    | _ when remaining <= 0 -> ()
    | (w, c) :: rest ->
        Printf.printf "%s %d\n" w c;
        print_top (remaining - 1) rest
  in
  print_top top_n sorted;
  Printf.printf "total %d unique %d\n" !total unique
