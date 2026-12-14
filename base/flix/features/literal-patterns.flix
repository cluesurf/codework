def httpLabel(code: Int32): String =
    match code {
        case 200 => "ok"
        case 404 => "not_found"
        case 500 => "server_error"
        case _   => "other"
    }

def main(): Unit \ IO =
    println(httpLabel(200));
    println(httpLabel(404));
    println(httpLabel(418))
