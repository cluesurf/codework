re 0.1 compact
// CLI harness for 03-binary-trees in Revia.

unit @binary_trees_cli

import @binary_trees from "./code.re"

cap @args: process.args@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %min_depth = 4
  %requested = match list.get_opt(%argv, 1) {
    ok(%raw) => match int.parse(%raw) {
      ok(%n) => %n
      err(_) => 14
    }
    err(_) => 14
  }

  %effective_max = if %requested < %min_depth + 2 { %min_depth + 2 } else { %requested }
  %stretch_depth = %effective_max + 1

  %stretch_check = @binary_trees.check_tree(@binary_trees.make_tree(%stretch_depth))
  %w1 = @stdout.write(text.format("stretch tree of depth {}\t check: {}\n", %stretch_depth, %stretch_check))

  %long_lived = @binary_trees.make_tree(%effective_max)

  %depth = %min_depth
  loop while %depth <= %effective_max {
    %iterations = int.shift_left(1, %effective_max - %depth + %min_depth)
    %total = 0
    %i = 0
    loop while %i < %iterations {
      %total = %total + @binary_trees.check_tree(@binary_trees.make_tree(%depth))
      %i = %i + 1
    }
    %w_step = @stdout.write(text.format("{}\t trees of depth {}\t check: {}\n", %iterations, %depth, %total))
    %depth = %depth + 2
  }

  %long_check = @binary_trees.check_tree(%long_lived)
  %w_last = @stdout.write(text.format("long lived tree of depth {}\t check: {}\n", %effective_max, %long_check))
  return match %w_last {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
