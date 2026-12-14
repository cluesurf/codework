re 0.1 compact
// CLI harness for 05-matrix-multiplication in Revia.

unit @matrix_multiplication_cli

import @matrix_multiplication from "./code.re"

cap @args: process.args@0.1.0
cap @fs: fs.read@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %input_path = match list.get_opt(%argv, 1) {
    ok(%p) => %p
    err(_) => return process.exit(1)
  }

  %raw = match @fs.read_utf8(%input_path) {
    ok(%text) => %text
    err(_) => return process.exit(1)
  }

  %tokens = text.split_whitespace(text.trim(%raw))
  %size = match int.parse(list.get(%tokens, 0)) {
    ok(%n) => %n
    err(_) => return process.exit(1)
  }
  %count = %size * %size

  %matrix_a = list.empty()
  %matrix_b = list.empty()
  %i = 0
  loop while %i < %count {
    %va = match float64.parse(list.get(%tokens, 1 + %i)) {
      ok(%f) => %f
      err(_) => return process.exit(1)
    }
    %vb = match float64.parse(list.get(%tokens, 1 + %count + %i)) {
      ok(%f) => %f
      err(_) => return process.exit(1)
    }
    %matrix_a = list.push(%matrix_a, %va)
    %matrix_b = list.push(%matrix_b, %vb)
    %i = %i + 1
  }

  %result = @matrix_multiplication.multiply_matrices(%size, %matrix_a, %matrix_b)
  %out = text.format(
    "size {}\ntrace {:.6}\nsum {:.6}\ncorners {:.6} {:.6} {:.6}\n",
    %result.size,
    %result.trace,
    %result.sum,
    %result.corner_first,
    %result.corner_mid,
    %result.corner_last
  )
  %printed = @stdout.write(%out)
  return match %printed {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
