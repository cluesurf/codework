actor Main
  new create(env: Env) =>
    var max_depth: U32 = 14
    try
      max_depth = env.args(1)?.u32()?
    end

    for line in BinaryTrees.run(max_depth).values() do
      env.out.print(line)
    end
