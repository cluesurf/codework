module ProceduralMacros

open FStar.Tactics
module R = FStar.Reflection

type point = { x : int; y : int }

let make_getter (field : string) : Tac R.sigelt =
  let name = cur_module () @ ["get_" ^ field] in
  let body = if field = "x" then `(fun (p : point) -> p.x) else `(fun (p : point) -> p.y) in
  let lb = R.pack_lb ({
    R.lb_fv = R.pack_fv name;
    R.lb_us = [];
    R.lb_typ = `(point -> int);
    R.lb_def = body;
  }) in
  R.pack_sigelt (R.Sg_Let false [lb])

let make_getters () : Tac R.decls =
  [make_getter "x"; make_getter "y"]

%splice[get_x; get_y] (make_getters ())

let sample_x : int = get_x { x = 3; y = 8 }
let sample_y : int = get_y { x = 3; y = 8 }
