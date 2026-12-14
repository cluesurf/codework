var ports = {
  http: 80
  https: 443
  ssh: 22
}

output httpsPort int = ports['https']
