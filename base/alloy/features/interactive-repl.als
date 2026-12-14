open util/integer

// Expressions can be queried live in the Alloy Analyzer Evaluator REPL
fun interactiveResult: Int {
  let x = 21 | mul[x, 2]
}

run { interactiveResult = 42 } for 7 Int
