let items = [10, 20, 30, 40, 50]
let middle = ($items | slice 1..<4)

print $middle
print ($middle | math sum)
