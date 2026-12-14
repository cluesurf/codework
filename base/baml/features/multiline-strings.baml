function makeAddress() -> string {
  `Line 1
Line 2`
}

function main() -> void {
  let address = makeAddress();
  let lines = address.split("\n");
  log.info(lines.length());
}
