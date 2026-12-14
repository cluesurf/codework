# Scoped modules qualify identically named Format bindings under distinct paths.
┌─╴Csv
  Format ← |1.1 /◇($"_,_")
└─╴

┌─╴Tsv
  Format ← |1.1 /◇($"_\t_")
└─╴

Row ← {"a" "b"}
CsvOut ← Csv~Format Row
TsvOut ← Tsv~Format Row

⍤ "expected a,b" ≍ "a,b" CsvOut
⍤ "expected tab-separated" ≍ "a\tb" TsvOut
&p {CsvOut TsvOut}
