import Iter "mo:base/Iter";

let greeting : Text = "Hello, \"world\"\n";
let chars : [Char] = Iter.toArray(greeting.chars());

assert (greeting.size() == 15);
assert (chars[7] == '\"');
assert (chars[14] == '\n');
