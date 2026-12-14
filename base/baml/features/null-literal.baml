function display_name(nickname: string?) -> string {
  if (nickname == null) {
    return "guest";
  }
  nickname
}

function main() -> void {
  let nickname: string? = null;
  log.info(display_name(nickname));
  log.info(display_name("Ada"));
  log.info(display_name(""));
}
