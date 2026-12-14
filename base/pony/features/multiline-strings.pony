actor Main
  new create(env: Env) =>
    let address: String =
      """
      Line 1
      Line 2"""
    let lines = address.split_by("\n")
    env.out.print(address)
    env.out.print(lines.size().string()) // 2
