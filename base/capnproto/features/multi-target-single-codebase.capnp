@0xe35ed1053aa578d6;

# Compile one schema to multiple ecosystems with capnp compile plugins:
#   capnp compile -orust multi-target-single-codebase.capnp
#   capnp compile -ots   multi-target-single-codebase.capnp
annotation targetPackage(file) :Text;

$targetPackage("greeter");

interface Greeter {
  greet @0 (name :Text) -> (greeting :Text);
}

struct GreetingFixture {
  name @0 :Text = "Ada";
  expected @1 :Text = "Hello, Ada!";
}

const sampleFixture :GreetingFixture = ();
