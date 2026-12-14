(* OCaml's tracing GC keeps reachable chains alive and reclaims orphan cycles. *)
type link = { value : string; mutable next : link option };;

let build_orphan_cycle () =
  let a = { value = "orphanA"; next = None } in
  let b = { value = "orphanB"; next = Some a } in
  a.next <- Some b;
  let weak = Weak.create 2 in
  Weak.set weak 0 (Some a);
  Weak.set weak 1 (Some b);
  weak;;

let () =
  let tail = { value = "tail"; next = None } in
  let middle = { value = "middle"; next = Some tail } in
  let head = { value = "head"; next = Some middle } in
  let weak_orphans = build_orphan_cycle () in
  Gc.full_major ();
  let reached = match head.next with
    | Some m -> (match m.next with Some t -> t.value | None -> "")
    | None -> "" in
  assert (reached = "tail");
  assert (Weak.get weak_orphans 0 = None && Weak.get weak_orphans 1 = None);;
