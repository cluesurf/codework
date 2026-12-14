struct Endpoint {
  host : String
  port : Int
}

fn main {
  let host = "api.local"
  let port = 443
  let endpoint : Endpoint = { host, port }
  let { host, port } = endpoint
  println("\{host}:\{port}")
}
