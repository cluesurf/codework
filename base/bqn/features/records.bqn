# Immutable records modeled as BQN namespaces with named exported fields
Book ← {
  title ⇐ 𝕨
  pages ⇐ 𝕩
}

Summarize ← {
  𝕩.title ∾ " (" ∾ (•Fmt 𝕩.pages) ∾ " pages)"
}

sicp ← "SICP" Book 657
Summarize sicp   # "SICP (657 pages)"
