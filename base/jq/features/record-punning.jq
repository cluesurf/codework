"api.local" as $host
| 443 as $port
| { $host, $port } as $endpoint
| $endpoint as { $host, $port }
| { endpoint: $endpoint, address: "\($host):\($port)" }
