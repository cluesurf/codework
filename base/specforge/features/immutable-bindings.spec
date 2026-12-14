spec "immutable-port" {
  version "0.1.0"
}

type service_port "Fixed binding port = 8080; duplicate declaration is rejected" {
  status verified
}

behavior next_port "Compute next_port = port + 1 without mutating service_port" {
  status   verified
  contract "Reads port = 8080 and yields 8081"
  types    [service_port]

  verify unit "next_port equals 8081"
}
