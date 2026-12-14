import "code"

entry main [m] (ids: [m]i64) (timeouts_ms: [m]i64) (delays_ms: [m]i64) (statuses: [m]i64) (values: [m]i64) (concurrency: i64) : ([m]i64, [m]i64, [m]i64, i64, i64, i64) =
  run_concurrent_tasks ids timeouts_ms delays_ms statuses values concurrency
