let () =
  let scores = Hashtbl.create 8 in
  Hashtbl.add scores "ada" 95;
  Hashtbl.add scores "lin" 88;
  Hashtbl.add scores "sam" 91;
  Hashtbl.replace scores "lin" 92;
  assert (Hashtbl.find scores "lin" = 92);
  assert (Hashtbl.find scores "ada" = 95);
  Printf.printf "lin=%d, ada=%d\n" (Hashtbl.find scores "lin") (Hashtbl.find scores "ada")
