class secret_counter =
  object
    (* Instance variables declared with [val] are always private to the class. *)
    val mutable count = 0
    method next =
      count <- count + 1;
      count
  end

(* Accessing [counter#count] outside [secret_counter] fails at compile time. *)
let () =
  let counter = new secret_counter in
  assert (counter#next = 1);
  assert (counter#next = 2);
  Printf.printf "%d\n" counter#next
