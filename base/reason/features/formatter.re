/* Format deterministically into canonical Reason style with:
   refmt --in-place formatter.re (or: dune fmt) */
let greet = name => {
  let trimmed = String.trim(name);
  Printf.sprintf("Hello, %s!", trimmed);
};

let () = {
  assert(greet(" Ada ") == "Hello, Ada!");
  print_endline(greet(" Ada "));
};
