re 0.1 compact
// CLI harness for 02-prime-sieve in Revia.

unit @prime_sieve_cli

import @prime_sieve from "./code.re"

cap @args: process.args@0.1.0
cap @stdout: process.stdout@0.1.0

fn @main() -> process.status {
  %argv = @args.list()
  %limit = match list.get_opt(%argv, 1) {
    ok(%raw) => match int.parse(%raw) {
      ok(%n) => %n
      err(_) => 1000000
    }
    err(_) => 1000000
  }

  %summary = @prime_sieve.prime_sieve(%limit)
  %line = text.format("{} {} {}\n", %summary.count, %summary.last_prime, %summary.sum)
  %printed = @stdout.write(%line)
  return match %printed {
    ok(_) => process.exit(0)
    err(_) => process.exit(1)
  }
}
