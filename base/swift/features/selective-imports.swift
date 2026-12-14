// Module Stats exports min, max, and abs; importing only min and max keeps abs unbound.
import func Stats.min
import func Stats.max

let smallest = min(3, 7)
let largest = max(3, 7)
print(smallest, largest)
// Calling Stats.abs(-3) without importing it fails compilation.
