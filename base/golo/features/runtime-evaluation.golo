module demo.RuntimeEvaluation

import gololang.EvaluationEnvironment

function main = |args| {
  let env = EvaluationEnvironment()
  let source = "6 * 7"
  let result = env: run("return " + source)
  println(result)
}
