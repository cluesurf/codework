let
  countWords =
    words:
    builtins.foldl' (
      acc: word:
      acc // { ${word} = (acc.${word} or 0) + 1; }
    ) { } words;
  counts = countWords [ "apple" "pear" "apple" ];
  bananaCount = counts.banana or 0;
in
assert counts == { apple = 2; pear = 1; };
assert bananaCount == 0;
{
  inherit counts bananaCount;
}
