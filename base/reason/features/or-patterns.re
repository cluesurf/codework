let is_weekend = day =>
  switch (day) {
  | "Sat"
  | "Sun" => true
  | _ => false
  };

let () = {
  assert(is_weekend("Sat") == true);
  assert(is_weekend("Sun") == true);
  assert(is_weekend("Mon") == false);
  Printf.printf("%b, %b, %b\n", is_weekend("Sat"), is_weekend("Sun"), is_weekend("Mon"));
};
