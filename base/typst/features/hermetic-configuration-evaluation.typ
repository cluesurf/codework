// Evaluated purely from static inputs with no clock or network access.
#let service-config = (
  host: "api.local",
  port: 8080,
  workers: 4,
)

#assert.eq(service-config.host, "api.local")
#assert.eq(service-config.port, 8080)
#assert.eq(service-config.workers, 4)
#raw(json.encode(service-config), lang: "json")
