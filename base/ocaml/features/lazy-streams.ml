let rec naturals start () = Seq.Cons (start, naturals (start + 1))

let rec take count stream =
  if count <= 0 then []
  else
    match stream () with
    | Seq.Nil -> []
    | Seq.Cons (head, tail) -> head :: take (count - 1) tail

let first_even_naturals count =
  naturals 1
  |> Seq.filter (fun n -> n mod 2 = 0)
  |> take count

let () =
  let evens = first_even_naturals 4 in
  assert (evens = [ 2; 4; 6; 8 ]);
  print_endline (String.concat ", " (List.map string_of_int evens))
