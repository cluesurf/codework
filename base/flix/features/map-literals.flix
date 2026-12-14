def lookupPort(service: String): Option[Int32] =
    let ports = Map#{"http" => 80, "https" => 443, "ssh" => 22};
    Map.get(service, ports)

def main(): Unit \ IO =
    println(lookupPort("https"));
    println(lookupPort("ssh"))
