function formatId(id: int | string) -> string {
  match (id) {
    let num: int => `#${num}`,
    let text: string => `@${text}`,
  }
}

function main() -> void {
  log.info(formatId(42));
  log.info(formatId("ada"));
}
