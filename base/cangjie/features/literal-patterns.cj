func httpLabel(code: Int64): String {
    match (code) {
        case 200 => "ok"
        case 404 => "not_found"
        case 500 => "server_error"
        case _ => "other"
    }
}

main() {
    println(httpLabel(200))
    println(httpLabel(404))
    println(httpLabel(418))
}
