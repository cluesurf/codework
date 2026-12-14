Connect(?Host : string, ?Port : int, ?Tls : logic) : string =
    Scheme := if (Tls?) then "https" else "http"
    "{Scheme}://{Host}:{Port}"

RunConnect() : string =
    Connect(?Tls := true, ?Port := 443, ?Host := "example.com")
