⍝ Reference-counted buffer releases deterministically on the last drop
log ← []
make_tracked ← {
  label ← ⍵
  •rc_box label { log ↩ log , [label] }
}

first ← make_tracked "alpha"
second ← first
first ↩ ⍬   ⍝ still alive via second
second ↩ ⍬  ⍝ last reference dropped; appends "alpha" to log
•print log  ⍝ ["alpha"]
