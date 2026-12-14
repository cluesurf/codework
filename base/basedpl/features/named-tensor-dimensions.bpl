⍝ String-keyed axes enforce semantic dimension names on tensor ops
feat_batch ← ["Feature":"f0" "f1" ; "Batch":"b0" "b1"]:[1.0 2.0 ◇ 3.0 4.0]
batch_feat ← ["Batch":"b0" "b1" ; "Feature":"f0" "f1"]:[5.0 6.0 ◇ 7.0 8.0]

mismatch ← •try { feat_batch + batch_feat } { "axis_mismatch" }
aligned ← feat_batch + (⍉ batch_feat)
•print [mismatch ("f1" "b0" ⌷ aligned)]  ⍝ ["axis_mismatch" 9.0]
