actor Main
  new create(env: Env) =>
    let port: U16 = 8080
    let next_port: U16 = port + 1
    // port = 9090 // compile error: can't assign to a let local
    env.out.print(port.string())      // 8080
    env.out.print(next_port.string()) // 8081
