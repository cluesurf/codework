⍝ Single quotes delimit strings; double quotes are literal and ⎕UCS 10 is LF.
greeting ← 'Hello, "world"', ⎕UCS 10

charCount ← ≢ greeting                  ⍝ 15
endsWithLf ← 10 = ⎕UCS ⊃ ¯1 ↑ greeting  ⍝ 1
hasQuotes ← '"' ∊ greeting              ⍝ 1
