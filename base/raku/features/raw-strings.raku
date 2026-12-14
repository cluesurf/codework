my Str $raw-path = Q'C:\users\ada\notes.txt';
my Int $backslashes = $raw-path.comb('\\').elems;

say $raw-path;
say $backslashes;
say $raw-path.chars;
