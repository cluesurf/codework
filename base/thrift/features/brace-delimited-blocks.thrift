// Brace-delimited struct and service blocks for bounded clamp RPC
struct ClampRequest {
  1: required i32 value,
  2: required i32 low,
  3: required i32 high,
}

service MathService {
  i32 clamp(1: required ClampRequest request),
}
