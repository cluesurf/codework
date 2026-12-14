def same_identity(left : Symbol, right : Symbol) : Bool
  left == right
end

left = :ready
right = :ready
paused = :paused

puts same_identity(left, right)
puts same_identity(left, paused)
