// Readonly attributes and const declarations forbid external reassignment
[Exposed=(Window, Worker)]
interface ServiceEndpoint {
  const unsigned short PORT = 8080;
  readonly attribute unsigned short nextPort;
};
