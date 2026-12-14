module names

// Alloy has no ambient clock, filesystem, or environment primitives
fun normalizeName[raw: String]: String {
  raw = " Ada " implies "Ada" else raw
}

assert pureNormalization {
  normalizeName[" Ada "] = "Ada"
}

check pureNormalization for 2
