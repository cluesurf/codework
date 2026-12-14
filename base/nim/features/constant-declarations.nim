const MAX_RETRIES = 3

proc totalAttempts(extra: int): int =
  MAX_RETRIES + extra

echo totalAttempts(2)
