let classify_sign n =
  if n > 0 then begin
    "positive"
  end else if n < 0 then begin
    "negative"
  end else begin
    "zero"
  end

let () =
  print_endline (classify_sign 5);
  print_endline (classify_sign (-2));
  print_endline (classify_sign 0)
