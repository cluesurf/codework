version 1.1

workflow map_literal_demo {
  Map[String, Int] ports = {
    "http": 80,
    "https": 443,
    "ssh": 22
  }
  output {
    Int https_port = ports["https"]
  }
}
