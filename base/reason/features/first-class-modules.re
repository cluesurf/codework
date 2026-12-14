module type Codec = {
  let encode: int => string;
};

module DecCodec = {
  let encode = string_of_int;
};

module HexCodec = {
  let encode = n => Printf.sprintf("%x", n);
};

let run_codec = (useHex, value) => {
  let (module C: Codec) =
    if (useHex) {
      (module HexCodec);
    } else {
      (module DecCodec);
    };
  C.encode(value);
};

let () = {
  assert(run_codec(false, 255) == "255");
  assert(run_codec(true, 255) == "ff");
  Printf.printf("%s, %s\n", run_codec(false, 255), run_codec(true, 255));
};
