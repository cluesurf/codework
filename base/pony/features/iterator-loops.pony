primitive WordMetrics
  fun total_chars(words: Array[String] box): USize =>
    var total: USize = 0
    for word in words.values() do
      total = total + word.size()
    end
    total

actor Main
  new create(env: Env) =>
    let words = ["ant"; "bear"; "cat"]
    env.out.print(WordMetrics.total_chars(words).string())        // 10
    env.out.print(WordMetrics.total_chars(Array[String]).string()) // 0
