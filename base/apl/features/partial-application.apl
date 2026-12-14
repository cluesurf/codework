⍝ Bind (∘) partially applies a dyadic function to fix its left operand.
FormatTag ← {
  ⍺, ⍵
}
InfoLog ← '[info] '∘FormatTag

message ← InfoLog 'ready'   ⍝ '[info] ready'
