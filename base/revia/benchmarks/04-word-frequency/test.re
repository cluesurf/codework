re 0.1 compact
// CLI harness for 04-word-frequency in Revia.

unit @word_frequency_cli

import @word_frequency from "./code.re"

cap @args: process.args@0.1.0
cap @fs: fs.read@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %input_path = match list.get_opt(%argv, 1) {
    ok(%p) => %p
    err(_) => return process.exit(1)
  }
  %top_n = match list.get_opt(%argv, 2) {
    ok(%raw) => match int.parse(%raw) {
      ok(%n) => %n
      err(_) => 10
    }
    err(_) => 10
  }

  %data = match @fs.read_bytes(%input_path) {
    ok(%raw) => %raw
    err(_) => return process.exit(1)
  }

  %result = @word_frequency.count_word_frequencies(%data)
  %limit = if %top_n < %result.unique_words { %top_n } else { %result.unique_words }
  %i = 0
  loop while %i < %limit {
    %entry = list.get(%result.entries, %i)
    %w = @stdout.write(text.format("{} {}\n", %entry.word, %entry.count))
    %i = %i + 1
  }

  %summary = @stdout.write(text.format("total {} unique {}\n", %result.total_words, %result.unique_words))
  return match %summary {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
