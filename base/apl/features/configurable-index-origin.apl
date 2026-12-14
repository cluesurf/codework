⍝ System variable ⎕IO switches array indexing between 0-origin and 1-origin.
ReadIndexOne ← {
  ⎕IO ← ⍵
  items ← 10 20 30
  items[1]
}

zeroOrigin ← ReadIndexOne 0   ⍝ 20
oneOrigin ← ReadIndexOne 1    ⍝ 10
