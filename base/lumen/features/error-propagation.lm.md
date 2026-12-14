cell parsePort(raw: String) -> result[Int, String]
  let port = parse_int(raw)?
  if port < 1 or port > 65535
    return err("port out of range")
  end
  return ok(port)
end

cell checkPrivileged(port: Int) -> result[Int, String]
  if port < 1024
    return err("privileged port")
  end
  return ok(port)
end

cell openPort(raw: String) -> result[Int, String]
  let port = parsePort(raw)?
  return checkPrivileged(port)
end
