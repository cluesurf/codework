def dynamic_sequence
  slot = 10
  sum = slot + 5
  slot = "ten"
  length = slot.length
  [sum, length]
end

p dynamic_sequence
