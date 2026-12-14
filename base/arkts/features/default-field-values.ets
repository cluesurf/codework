export interface ServerInit {
  host?: string;
  port?: number;
  tls?: boolean;
}

export class ServerOptions {
  host: string = "localhost";
  port: number = 8080;
  tls: boolean = false;

  constructor(init?: ServerInit) {
    if (init?.host !== undefined) {
      this.host = init.host;
    }
    if (init?.port !== undefined) {
      this.port = init.port;
    }
    if (init?.tls !== undefined) {
      this.tls = init.tls;
    }
  }
}

const options: ServerOptions = new ServerOptions({ port: 9000 });
console.log(options.host, options.port, options.tls);
