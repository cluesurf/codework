class val PortOk
  let port: U16
  new val create(port': U16) => port = port'

class val PortErr
  let reason: String
  new val create(reason': String) => reason = reason'

type PortResult is (PortOk | PortErr)

primitive Ports
  fun parse_port(raw: String): PortResult =>
    try PortOk(raw.u16()?) else PortErr("invalid port") end

  fun check_privileged(port: U16): PortResult =>
    if port < 1024 then PortErr("privileged port") else PortOk(port) end

  fun open_port(raw: String): PortResult =>
    match parse_port(raw)
    | let ok: PortOk => check_privileged(ok.port)
    | let failure: PortErr => failure
    end

actor Main
  new create(env: Env) =>
    for candidate in ["8080"; "80"].values() do
      match Ports.open_port(candidate)
      | let ok: PortOk => env.out.print("Ok(" + ok.port.string() + ")")
      | let failure: PortErr => env.out.print("Err(" + failure.reason + ")")
      end
    end
