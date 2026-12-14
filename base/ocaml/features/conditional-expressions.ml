let classify temperature =
  let tier =
    if temperature >= 30 then "hot"
    else if temperature >= 15 then "mild"
    else "cold"
  in
  tier

let () =
  assert (classify 32 = "hot");
  assert (classify 20 = "mild");
  assert (classify 5 = "cold");
  Printf.printf "%s, %s, %s\n" (classify 32) (classify 20) (classify 5)
