(* Generate HTML API docs with [ocamldoc -html built-in-documentation-generator.ml]
   or [dune build @doc]. *)

(** Computes a tax-inclusive price.

    @param price base unit price before tax
    @param rate fractional tax rate such as [0.08]
    @return total price including tax *)
let add_tax price rate = price *. (1.0 +. rate)

let () =
  let total = add_tax 100.0 0.08 in
  assert (Float.abs (total -. 108.0) < 1e-9);
  Printf.printf "%.2f\n" total
