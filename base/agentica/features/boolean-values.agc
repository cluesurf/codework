def main() -> Void
  is_ready = true
  has_error = false
  can_run = is_ready && !has_error
  blocked = !is_ready || has_error
  # Integers such as 1 are rejected where Bool is required.
  puts("can_run=#{can_run}, blocked=#{blocked}")
end
