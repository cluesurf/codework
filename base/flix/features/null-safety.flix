def findCity(code: String): Option[String] =
    match code {
        case "BKY" => Some("Berkeley")
        case _     => None
    }

def cityOrUnknown(code: String): String =
    findCity(code) |> Option.getWithDefault("unknown")

def main(): Unit \ IO =
    println(cityOrUnknown("BKY"));
    println(cityOrUnknown("ZZZ"))
