@0x9c58b64c9c4419f4;

struct ConnectionParams {
  host @0 :Text;
  port @1 :UInt16;
  tls @2 :Bool;
}

interface NetworkClient {
  connect @0 (host :Text, port :UInt16, tls :Bool) -> (url :Text);
}

# Named fields bind by parameter name in any order.
const reorderedCall :ConnectionParams = (
  tls = true,
  port = 443,
  host = "example.com"
);

const expectedUrl :Text = "https://example.com:443";
