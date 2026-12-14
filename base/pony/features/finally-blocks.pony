primitive ResourceRunner
  fun run_with_cleanup(should_fail: Bool, log: Array[String]): None ? =>
    try
      log.push("open")
      if should_fail then
        error
      end
    else
      error
    then
      // The `then` clause always runs on both normal and error exits.
      log.push("closed")
    end

actor Main
  new create(env: Env) =>
    let ok_log = Array[String]
    try ResourceRunner.run_with_cleanup(false, ok_log)? end
    let err_log = Array[String]
    try ResourceRunner.run_with_cleanup(true, err_log)? end
    env.out.print(ok_log.size().string() + ", " + err_log.size().string()) // 2, 2
