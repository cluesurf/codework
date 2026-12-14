// CodeQL provides no clock, filesystem, or environment I/O primitives.
module Names {
  bindingset[s]
  string normalizeName(string s) {
    result = s.trim()
  }
}

select Names::normalizeName(" Ada ")
