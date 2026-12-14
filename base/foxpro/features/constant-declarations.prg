#DEFINE MAX_RETRIES 3

? totalAttempts(2)  && 5

FUNCTION totalAttempts(extra)
  RETURN MAX_RETRIES + extra
ENDFUNC
