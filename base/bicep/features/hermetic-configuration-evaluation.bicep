param host string = 'api.local'
param port int = 8080
param workers int = 4

var serviceConfig = {
  host: host
  port: port
  workers: workers
}

output config object = serviceConfig
