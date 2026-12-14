def parsePort(text: String): Result[String, Int32] =
    match Int32.fromString(text) {
        case None                                => Err("invalid port")
        case Some(port) if port < 1 or port > 65535 => Err("out of range")
        case Some(port)                          => Ok(port)
    }

def main(): Unit \ IO =
    println(parsePort("8080"));
    println(parsePort("0"));
    println(parsePort("abc"))
