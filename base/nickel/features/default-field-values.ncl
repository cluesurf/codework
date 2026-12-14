let ServerOptions = {
  host | String | default = "localhost",
  port | Number | default = 8080,
  tls | Bool | default = false,
}
in
let configured | ServerOptions = {
  port = 9000,
}
in
configured
