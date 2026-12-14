primitive Ping
  fun record_ping(): None =>
    None

  fun verify_unit(): Bool =>
    let done: None = record_ping()
    done is None

actor Main
  new create(env: Env) =>
    env.out.print(Ping.verify_unit().string()) // true
