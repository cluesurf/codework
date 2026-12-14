// Chomp text block (|||-) strips the shared leading indentation prefix
// while preserving deeper relative indentation on subsequent lines.
local poem = |||-
  first
    second
|||;

{
  poem: poem,
  lines: std.split(poem, '\n'),
  startsWithFirst: std.startsWith(poem, 'first'),
}
