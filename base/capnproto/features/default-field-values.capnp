@0x9ee57fd183c8700a;

struct ServerOptions {
  host @0 :Text = "localhost";
  port @1 :UInt16 = 8080;
  tls @2 :Bool = false;
}

# Omitted fields inherit host = "localhost" and tls = false automatically.
const customPortOptions :ServerOptions = (port = 9000);
