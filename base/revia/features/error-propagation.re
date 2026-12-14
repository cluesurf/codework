re 0.1 compact
unit @port_check

fn @parse_port(%raw: text.utf8) -> result<int, text.utf8> {
  return match int.parse(%raw) {
    ok(%p) => if %p >= 1 && %p <= 65535 { ok(%p) } else { err("out_of_range") }
    err(_) => err("not_an_int")
  }
}

fn @check_privileged(%port: int) -> result<int, text.utf8> {
  if %port < 1024 { return err("privileged_port") }
  return ok(%port)
}

fn @validate_port(%raw: text.utf8) -> result<int, text.utf8> {
  %port = @parse_port(%raw)?
  return @check_privileged(%port)
}
