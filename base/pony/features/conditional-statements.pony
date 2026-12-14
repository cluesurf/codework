primitive SignLogger
  fun record_sign(n: I64, log: Array[String]) =>
    if n > 0 then
      log.push("pos")
    elseif n == 0 then
      log.push("zero")
    else
      log.push("neg")
    end

actor Main
  new create(env: Env) =>
    let log = Array[String]
    SignLogger.record_sign(4, log)
    SignLogger.record_sign(0, log)
    SignLogger.record_sign(-9, log)
    for entry in log.values() do
      env.out.print(entry)
    end
