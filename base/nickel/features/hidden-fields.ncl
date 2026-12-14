{
  base_port | not_exported = 8000,
  http_port = base_port + 80,
  metrics_port = base_port + 90,
}
