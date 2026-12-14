⍝ Workspaces snapshot the entire live heap to disk for instant resumption.
sessionCounter ← 42
⎕SAVE 'snap.dws'

⍝ Reloading in a fresh session via )LOAD snap.dws restores sessionCounter = 42.
restored ← sessionCounter   ⍝ 42
