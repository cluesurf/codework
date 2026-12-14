#import "Basic";

Server_Options :: struct {
    host := "localhost";
    port := 8080;
    tls  := false;
}

main :: () {
    options := Server_Options.{ port = 9000 };
    print("host=% port=% tls=%\n", options.host, options.port, options.tls);
}
