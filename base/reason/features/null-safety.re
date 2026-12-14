let findCity = code =>
  switch (code) {
  | "BKY" => Some("Berkeley")
  | _ => None
  };

let cityOrUnknown = code =>
  switch (findCity(code)) {
  | Some(city) => city
  | None => "unknown"
  };

let () = {
  assert(cityOrUnknown("BKY") == "Berkeley");
  assert(cityOrUnknown("ZZZ") == "unknown");
  Printf.printf("%s, %s\n", cityOrUnknown("BKY"), cityOrUnknown("ZZZ"));
};
