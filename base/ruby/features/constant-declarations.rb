MAX_RETRIES = 3

def total_attempts(extra)
  MAX_RETRIES + extra
end

puts total_attempts(2)
