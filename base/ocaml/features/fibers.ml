(* Uses OCaml 5 Effect.Deep to suspend and resume a cooperative fiber. *)
open Effect
open Effect.Deep

type _ Effect.t += Yield : string -> unit Effect.t

let run_two_step_fiber () =
  let collected = ref [] in
  let fiber () =
    perform (Yield "step1");
    perform (Yield "step2")
  in
  match_with fiber ()
    {
      retc = Fun.id;
      exnc = raise;
      effc =
        (fun (type a) (eff : a Effect.t) ->
          match eff with
          | Yield label ->
              Some
                (fun (k : (a, _) continuation) ->
                  collected := !collected @ [ label ];
                  continue k ())
          | _ -> None);
    };
  !collected

let () =
  let steps = run_two_step_fiber () in
  assert (steps = [ "step1"; "step2" ]);
  print_endline (String.concat ", " steps)
