type node = { label : string }

let make_node suffix = { label = String.concat "" [ "ca"; suffix ] }

let () =
  let weak = Weak.create 1 in
  let strong = ref (Some (make_node "che")) in
  Weak.set weak 0 !strong;
  assert (Weak.get weak 0 = Some { label = "cache" });
  strong := None;
  Gc.full_major ();
  assert (Weak.get weak 0 = None);
  print_endline "weak reference cleared after GC"
