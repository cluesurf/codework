// Compile-time constant declaration reused in schema defaults
const i32 MAX_RETRIES = 3

struct RetryPlan {
  1: required i32 baseRetries = MAX_RETRIES,
  2: required i32 extra = 2,
}

service RetryService {
  i32 totalAttempts(1: required i32 extra),
}
