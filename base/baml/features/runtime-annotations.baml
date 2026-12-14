// BAML retains schema and field annotations at runtime for reflection and prompts.
class RouteMetadata {
  path: string @alias("route_path") @description("/health")
}

function healthCheck() -> RouteMetadata {
  RouteMetadata { path: "/health" }
}

function main() -> void {
  let meta = healthCheck();
  log.info(meta.path);
}
