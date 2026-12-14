WITH {
  http: 80,
  https: 443,
  ssh: 22
} AS ports
RETURN ports["https"] AS httpsPort;
