# Checked by Ruby's TypeProf / Steep type inference without redundant local annotations.
def sum_doubled
  numbers = [1, 2, 3]
  doubled = numbers.map { |value| value * 2 }
  doubled.sum
end

puts sum_doubled
