⍝ Runtime values carry their own types, allowing slot to hold numbers then text.
DynamicSequence ← {
  slot ← 10
  first ← slot + 5
  slot ← 'ten'
  second ← ≢ slot
  first second
}

result ← DynamicSequence 0   ⍝ 15 3
