@0xc45882beb585fec8;

const greeting :Text = "Hello, \"world\"\n";
const greetingLength :UInt32 = 15;

struct GreetingMessage {
  text @0 :Text = "Hello, \"world\"\n";
  byteLength @1 :UInt32 = 15;
}

const defaultGreeting :GreetingMessage = (
  text = .greeting,
  byteLength = .greetingLength
);
