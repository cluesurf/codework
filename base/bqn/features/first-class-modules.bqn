# Namespaces act as first-class modules passed and unpacked at runtime
decCodec ← {
  Encode ⇐ { •Fmt 𝕩 }
}

hexCodec ← {
  digits ← "0123456789abcdef"
  Encode ⇐ {
    𝕩 = 0 ? "0" ;
    Step ← { 𝕊 ⟨n, out⟩: ⟨⌊ n ÷ 16, (digits ⊑˜ 16 | n) ∾ out⟩ }
    ⟨·, hex⟩ ← Step •_while_ { (⊑𝕩) > 0 } ⟨𝕩, ""⟩
    hex
  }
}

RunCodec ← {
  useHex ← 𝕨
  codec ← { useHex ? hexCodec ; decCodec }
  ⟨Encode⟩ ← codec
  Encode 𝕩
}

⟨0 RunCodec 255, 1 RunCodec 255⟩   # ⟨"255", "ff"⟩
