MAX_RETRIES = 3

def total_attempts(extra : Int32) : Int32
  MAX_RETRIES + extra
end

puts total_attempts(2)
