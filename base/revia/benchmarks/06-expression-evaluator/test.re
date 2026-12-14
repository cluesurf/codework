re 0.1 compact
// CLI harness for 06-expression-evaluator in Revia.

unit @expression_evaluator_cli

import @expression_evaluator from "./code.re"

cap @args: process.args@0.1.0
cap @fs: fs.read@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %input_path = match list.get_opt(%argv, 1) {
    ok(%p) => %p
    err(_) => return process.exit(1)
  }

  %content = match @fs.read_utf8(%input_path) {
    ok(%text) => %text
    err(_) => return process.exit(1)
  }

  for %raw in text.lines(%content) {
    %line = text.trim(%raw)
    if text.length(%line) == 0 || text.starts_with(%line, "#") {
      continue
    }
    %rendered = match @expression_evaluator.evaluate_line(%line) {
      ok(%val) => {
        %norm = if math.abs(%val) < 1e-12 { 0.0 } else { %val }
        text.format("ok {:.6}\n", %norm)
      }
      err(%tag) => text.format("error {}\n", %tag)
    }
    %w = @stdout.write(%rendered)
  }

  return process.exit(0)
}
