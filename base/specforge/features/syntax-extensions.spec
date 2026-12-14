spec "repeat-extension" {
  version "0.1.0"
}

// Domain vocabulary loaded from a versioned WebAssembly extension
use "@specforge/control-flow"

behavior repeat_increment "Expand repeat 3 times do total = total + 1" {
  status   verified
  contract "Executes body 3 times starting from total = 0 to yield total = 3"

  verify unit "total equals 3 after 3 repetitions"
}
