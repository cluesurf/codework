(
var greet = { |name, punctuation = "!"|
    "Hello, " ++ name ++ punctuation
};
[greet.value("Ada"), greet.value("Ada", "?")].postln;
)
