function findNick(id: int) -> string? {
  if (id == 1) {
    return "ada";
  }
  null
}

function nickLength(id: int) -> int {
  match (findNick(id)) {
    null => 0,
    let name: string => name.length(),
  }
}

function main() -> void {
  log.info(nickLength(1));
  log.info(nickLength(9));
}
