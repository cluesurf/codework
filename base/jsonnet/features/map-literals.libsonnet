local ports = {
  http: 80,
  https: 443,
  ssh: 22,
};

local lookupPort(name) = ports[name];

{
  httpsPort: lookupPort('https'),   // 443
  sshPort: lookupPort('ssh'),       // 22
}
