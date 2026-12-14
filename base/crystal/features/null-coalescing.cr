def resolve_timeout(timeout : Int32?) : Int32
  timeout || 30
end

puts resolve_timeout(nil)
puts resolve_timeout(0)
puts resolve_timeout(10)
