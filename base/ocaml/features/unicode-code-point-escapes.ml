let badge = "\u{03BB} \u{1F680}"

let utf8_scalar_values text =
  let length = String.length text in
  let rec loop index accumulator =
    if index >= length then List.rev accumulator
    else
      let byte = Char.code text.[index] in
      if byte < 0x80 then
        loop (index + 1) (byte :: accumulator)
      else if byte land 0xE0 = 0xC0 then
        let code = ((byte land 0x1F) lsl 6) lor (Char.code text.[index + 1] land 0x3F) in
        loop (index + 2) (code :: accumulator)
      else if byte land 0xF0 = 0xE0 then
        let code =
          ((byte land 0x0F) lsl 12)
          lor ((Char.code text.[index + 1] land 0x3F) lsl 6)
          lor (Char.code text.[index + 2] land 0x3F)
        in
        loop (index + 3) (code :: accumulator)
      else
        let code =
          ((byte land 0x07) lsl 18)
          lor ((Char.code text.[index + 1] land 0x3F) lsl 12)
          lor ((Char.code text.[index + 2] land 0x3F) lsl 6)
          lor (Char.code text.[index + 3] land 0x3F)
        in
        loop (index + 4) (code :: accumulator)
  in
  loop 0 []

let () =
  assert (utf8_scalar_values badge = [ 0x03BB; 0x0020; 0x1F680 ]);
  print_endline badge
