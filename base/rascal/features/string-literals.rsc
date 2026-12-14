module Strings

import String;

bool checkGreeting() {
    str greeting = "Hello, \"world\"\n";
    return endsWith(greeting, "\n") && contains(greeting, "\"world\"");
}
