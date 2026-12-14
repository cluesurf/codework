#import "Basic";

connect :: (host: string, port: int, tls: bool) -> string {
    scheme := ifx tls then "https" else "http";
    return tprint("%://%:%", scheme, host, port);
}

main :: () {
    url := connect(tls = true, port = 443, host = "example.com");
    print("%\n", url);
}
