function joinTwo(
  first: string,
  second: string,
) -> string {
  `${first}-${second}`
}

function main() -> void {
  let colors: string[] = [
    "red",
    "green",
    "blue",
  ];
  log.info(colors.length());
  log.info(joinTwo("red", "blue",));
}
