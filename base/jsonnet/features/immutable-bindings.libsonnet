local port = 8080;
local nextPort = port + 1;

// Reassigning `port = 9090` is a syntax error in Jsonnet;
// bindings are immutable and derived updates build a fresh object.
local service = { port: port };
local overridden = service + { port: 9090 };

{
  port: port,                 // 8080
  nextPort: nextPort,         // 8081
  overriddenPort: overridden.port,
}
