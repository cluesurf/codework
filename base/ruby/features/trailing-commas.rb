colors = [
  "red",
  "green",
  "blue",
]

palette = {
  first: colors[0],
  second: colors[2],
}

def join_two(first, second)
  "#{first}-#{second}"
end

puts colors.length
puts join_two(palette[:first], palette[:second])
