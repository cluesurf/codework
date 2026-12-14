meta:
  id: service_config
  endian: le
instances:
  # Pure static configuration with no clock, env, or network access
  host:
    value: '"api.local"'
  port:
    value: 8080
  workers:
    value: 4
