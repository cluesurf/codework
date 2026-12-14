fn lookup_port(service : String) -> Int? {
  let ports : Map[String, Int] = { "http": 80, "https": 443, "ssh": 22 }
  ports.get(service)
}

fn main {
  println("\{lookup_port("https")} \{lookup_port("ssh")}")
}
