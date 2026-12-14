module ServicePorts {
  fun httpsPort : Number {
    let ports = {
      "http" => 80,
      "https" => 443,
      "ssh" => 22
    }

    Map.get(ports, "https") |> Maybe.withDefault(0)
  }
}
