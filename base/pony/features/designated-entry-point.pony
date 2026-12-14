actor Main
  new create(env: Env) =>
    env.out.print("ready")
    env.exitcode(0)
