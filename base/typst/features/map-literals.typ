#let ports = (
  http: 80,
  https: 443,
  ssh: 22,
)

#let lookup-port(service) = ports.at(service)

#assert.eq(lookup-port("https"), 443)
#assert.eq(lookup-port("ssh"), 22)
