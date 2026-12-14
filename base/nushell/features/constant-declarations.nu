const MAX_RETRIES = 3

def total-attempts [extra: int]: nothing -> int {
  $MAX_RETRIES + $extra
}

print (total-attempts 2)
