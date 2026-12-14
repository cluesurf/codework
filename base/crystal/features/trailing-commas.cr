colors = [
  "red",
  "green",
  "blue",
]

def join_two(
  first : String,
  second : String,
) : String
  "#{first}-#{second}"
end

puts colors.size
puts join_two(
  "red",
  "blue",
)
