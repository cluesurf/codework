# Composable lenses via tacit selectors and Structural Under (⌾)
Address           ← 1⊸⊑
ZipCode           ← 1⊸⊑
CompanyAddressZip ← ZipCode∘Address

company ← ⟨"Acme", ⟨"Berkeley", "94704"⟩⟩

oldZip  ← CompanyAddressZip company                  # "94704"
updated ← ("94720"˙)⌾CompanyAddressZip company       # immutable update
newZip  ← CompanyAddressZip updated                  # "94720"
origZip ← CompanyAddressZip company                  # "94704" (unchanged)
⟨oldZip, newZip, origZip⟩
