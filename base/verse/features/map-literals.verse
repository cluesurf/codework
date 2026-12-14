Ports : [string]int = map{
    "http" => 80,
    "https" => 443,
    "ssh" => 22
}

LookupPort(Protocol : string) : int =
    Ports[Protocol] or 0

RunMapLiterals() : tuple(int, int) =
    (LookupPort("https"), LookupPort("ssh"))
