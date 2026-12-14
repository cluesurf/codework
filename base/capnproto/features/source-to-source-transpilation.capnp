@0xe3327ff8c6c4b645;

# Transpile this schema to readable target source files via capnp compile:
#   capnp compile -oc++ source-to-source-transpilation.capnp
#   capnp compile -ots  source-to-source-transpilation.capnp
annotation generatedNamespace(file) :Text;

$generatedNamespace("greeter");

struct GreetRequest {
  name @0 :Text;
}

struct GreetResponse {
  message @0 :Text;
}

interface Greeter {
  greet @0 (name :Text) -> (message :Text);
}

const sampleRequest :GreetRequest = (name = "Ada");
const sampleResponse :GreetResponse = (message = "Hello, Ada!");
