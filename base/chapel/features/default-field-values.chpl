record ServerOptions {
  var host: string = "localhost";
  var port: int = 8080;
  var tls: bool = false;
}

const options = new ServerOptions(port = 9000);
assert(options.host == "localhost" && options.port == 9000 && !options.tls);
writeln(options);
