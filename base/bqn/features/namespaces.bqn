# Separate namespaces export identically named Format functions cleanly
JoinWith ← {
  sep ← 𝕨
  { 𝕨 ∾ sep ∾ 𝕩 }´ 𝕩
}

csv ← { Format ⇐ "," ⊸ JoinWith }
tsv ← { Format ⇐ ⟨@ + 9⟩ ⊸ JoinWith }

row ← ⟨"a", "b"⟩
⟨csv.Format row, tsv.Format row⟩   # ⟨"a,b", "a<TAB>b"⟩
