let word_frequencies data top_n =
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
  let rec take remaining acc = function
    | [] -> List.rev acc
    | _ when remaining <= 0 -> List.rev acc
    | x :: rest -> take (remaining - 1) (x :: acc) rest
  in
  (take top_n [] sorted, !total, unique)
