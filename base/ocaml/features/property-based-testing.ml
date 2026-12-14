(* Uses QCheck for property-based testing with automatic counterexample shrinking. *)
let reverse_involutive =
  QCheck.Test.make
    ~count:100
    ~name:"reverse_involutive"
    QCheck.(list small_int)
    (fun xs -> List.rev (List.rev xs) = xs)

let () =
  exit (QCheck_base_runner.run_tests [ reverse_involutive ])
