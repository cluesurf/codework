actor Main
  new create(env: Env) =>
    let greeting: String = "Hello, \"world\"\n"
    env.out.write(greeting)
    env.out.print(greeting.size().string()) // 15
