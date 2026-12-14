(* Uses OCaml 5 Effect.Deep with multicont for multi-shot resumption *)
open Effect
open Effect.Deep

type _ Effect.t += Shift : ((int -> int) -> int) -> int Effect.t

let reset thunk =
  match_with thunk ()
    {
      retc = Fun.id;
      exnc = raise;
      effc = (fun (type a) (eff : a Effect.t) ->
        match eff with
        | Shift body -> Some (fun (k : (a, _) continuation) ->
            let multi = Multicont.Deep.promote k in
            body (Multicont.Deep.resume multi))
        | _ -> None);
    }

let () =
  let total = reset (fun () -> 10 + perform (Shift (fun k -> k 3 + k 5))) in
  Printf.printf "%d\n" total
