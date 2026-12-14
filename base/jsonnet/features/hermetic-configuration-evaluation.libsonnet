// Hermetic configuration: output depends strictly on explicit static inputs,
// with zero access to system clock, environment variables, or network sockets.
local buildServiceConfig(host, port, workers) = {
  host: host,
  port: port,
  workers: workers,
};

{
  serviceConfig: buildServiceConfig('api.local', 8080, 4),
}
