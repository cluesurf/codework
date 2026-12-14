let total =
  let items = [1; 2; 3] in
  let doubled = List.map (fun x -> x * 2) items in
  List.fold_left ( + ) 0 doubled
