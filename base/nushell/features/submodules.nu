module math {
  export def square [x: int]: nothing -> int {
    $x * $x
  }

  export module test {
    export def run []: nothing -> bool {
      (square 5) == 25
    }
  }
}

use math
use math test

print (math square 5)
print (test run)
