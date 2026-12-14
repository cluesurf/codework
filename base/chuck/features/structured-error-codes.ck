// Assigning a string literal to an int variable fails ChucK's static type checker:
// [type-error.ck]:line(3): cannot assign 'string' to 'int' (incompatible types)
"abc" => int count;
<<< count >>>;
