class virtual shape =
  object (self)
    method virtual area : float
    method summary = Printf.sprintf "area=%.1f" self#area
  end

class rectangle width height =
  object
    inherit shape
    method area = width *. height
  end

(* [new shape] is rejected at compile time because [shape] is virtual. *)
let () =
  let rect = new rectangle 4.0 5.0 in
  assert (rect#summary = "area=20.0");
  print_endline rect#summary
