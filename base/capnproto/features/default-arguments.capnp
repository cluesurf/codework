@0xf5483dd671de96cc;

struct GreetCall {
  name @0 :Text;
  punctuation @1 :Text = "!";
}

interface Greeter {
  greet @0 (name :Text, punctuation :Text = "!") -> (message :Text);
}

# Omitting punctuation uses "!"; supplying "?" overrides the default.
const defaultPunctuationCall :GreetCall = (name = "Ada");
const customPunctuationCall :GreetCall = (name = "Ada", punctuation = "?");
const defaultOutput :Text = "Hello, Ada!";
const customOutput :Text = "Hello, Ada?";
