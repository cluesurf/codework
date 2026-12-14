fn format_port(port : Int?) -> String {
  if port is Some(value) {
    ":\{value}"
  } else {
    "default"
  }
}

fn main {
  println("\{format_port(Some(8080))} \{format_port(None)}")
}
