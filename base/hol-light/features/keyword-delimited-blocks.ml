(* Compound expressions use explicit begin and end keyword delimiters. *)
let classify_sign n =
  begin
    if n > 0 then begin
      "positive"
    end else if n < 0 then begin
      "negative"
    end else begin
      "zero"
    end
  end;;

let () =
  assert (classify_sign 5 = "positive");
  assert (classify_sign (-2) = "negative");
  assert (classify_sign 0 = "zero");
  Printf.printf "%s\n" (classify_sign 5);;
