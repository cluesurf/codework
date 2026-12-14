let letter = 'A';
let omega = Uchar.of_int(0x03A9);

let codePointOfChar = character => Uchar.to_int(Uchar.of_char(character));

let () = {
  let letterCode = codePointOfChar(letter);
  let omegaCode = Uchar.to_int(omega);
  assert(letterCode == 65);
  assert(omegaCode == 937);
  Printf.printf("%d, %d\n", letterCode, omegaCode);
};
