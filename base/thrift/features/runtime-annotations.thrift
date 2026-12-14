// Structured Thrift annotations attached to service methods and structs
struct HealthStatus {
  1: required string state = "ok",
} (api.version = "v1")

service HealthService {
  HealthStatus healthCheck() (
    route.path = "/health",
    http.method = "GET",
  )
}
