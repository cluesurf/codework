type node = { value : string; mutable next : node option }

let () =
  let tail = { value = "tail"; next = None } in
  let head = { value = "head"; next = Some { value = "middle"; next = Some tail } } in
  let weak_ref = Weak.create 1 in
  let () =
    let orphan_a = { value = "a"; next = None } in
    let orphan_b = { value = "b"; next = Some orphan_a } in
    orphan_a.next <- Some orphan_b;
    Weak.set weak_ref 0 (Some orphan_a)
  in
  Gc.full_major ();
  let tail_label = match head.next with Some { next = Some t; _ } -> t.value | _ -> "" in
  Printf.printf "tail=%s orphan_alive=%b\n" tail_label (Weak.check weak_ref 0)
