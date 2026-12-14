sub grapheme-count(Str $text --> Int) { $text.chars }
sub grapheme-at(Str $text, Int $index --> Str) { $text.substr($index, 1) }

my Str $word = "ca\x[0301]fe\x[0301]";
say grapheme-count($word);
say grapheme-at($word, 1);
say $word.NFD.codes;
