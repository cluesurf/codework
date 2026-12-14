# Functions capture bindings from their definition site, not the caller
base ← 10
AddBase ← { 𝕩 + base }

RunWithShadow ← {
  base ← 100
  AddBase 𝕩
}

RunWithShadow 5   # 15
