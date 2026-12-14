open Effect
open Effect.Deep

type _ Effect.t += Ask : string Effect.t

let greet () =
  let name = perform Ask in
  "Hello, " ^ name ^ "!"

let message =
  match_with greet ()
    {
      retc = (fun value -> value);
      exnc = raise;
      effc =
        (fun (type a) (eff : a Effect.t) ->
          match eff with
          | Ask -> Some (fun (k : (a, _) continuation) -> continue k "Ada")
          | _ -> None);
    }

let () = print_endline message
