export class ServerOptions {
  host: string = "localhost";
  port: i32 = 8080;
  tls: bool = false;

  constructor(port: i32 = 8080) {
    this.port = port;
  }
}

export function makeServerOptions(): ServerOptions {
  return new ServerOptions(9000);
}

const options = makeServerOptions();
assert(options.host == "localhost");
assert(options.port == 9000);
assert(options.tls == false);
