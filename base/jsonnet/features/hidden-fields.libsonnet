// `::` declares a hidden field available via `self` during evaluation
// but omitted from the materialized JSON output.
{
  basePort:: 8000,
  httpPort: self.basePort + 80,
  metricsPort: self.basePort + 90,
}
