elements = {10, 20, 30, 40, 50}
total = 0
-- Slice iteration from 1-based index 2 through 4 visits 20, 30, 40 without copying
for value in *elements[2, 4]
  total += value

print total
