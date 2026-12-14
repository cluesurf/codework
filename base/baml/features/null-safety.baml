function findCity(code: string) -> string? {
  if (code == "BKY") {
    return "Berkeley";
  }
  null
}

function cityOrUnknown(code: string) -> string {
  match (findCity(code)) {
    null => "unknown",
    let city: string => city,
  }
}

function main() -> void {
  log.info(cityOrUnknown("BKY"));
  log.info(cityOrUnknown("ZZZ"));
}
