// Dictionary members declare explicit defaults for omitted keys
dictionary ServerOptions {
  DOMString host = "localhost";
  unsigned short port = 8080;
  boolean tls = false;
};

[Exposed=(Window, Worker)]
interface ServerFactory {
  undefined configure(optional ServerOptions options = {});
};
