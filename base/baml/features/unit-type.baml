function recordPing() -> void {
  log.info("ping");
}

function verifyUnit() -> bool {
  let done: void = recordPing();
  let _ = done;
  true
}

function main() -> void {
  log.info(verifyUnit());
}
