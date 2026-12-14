module Int_map = Map.Make (Int)

let to_list vector = List.map snd (Int_map.bindings vector)

let derive_version base_values extra =
  let base =
    List.mapi (fun index value -> (index, value)) base_values
    |> List.to_seq
    |> Int_map.of_seq
  in
  let next = Int_map.add (Int_map.cardinal base) extra base in
  (to_list base, to_list next)

let () =
  let original, updated = derive_version [ 1; 2; 3 ] 4 in
  assert (original = [ 1; 2; 3 ]);
  assert (updated = [ 1; 2; 3; 4 ])
