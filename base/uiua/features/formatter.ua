# Format deterministically with the official formatter: `uiua fmt formatter.ua`
# Normalizes spacing and replaces ASCII primitive names with canonical Uiua glyphs.
Greet ← |1.1 $"Hello, _!"

Message ← Greet "Ada"
⍤ "expected Hello, Ada!" ≍ "Hello, Ada!" Message
&p Message
