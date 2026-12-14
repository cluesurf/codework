MACHINE NameNormalizer
CONSTANTS trimmed
PROPERTIES
  trimmed : STRING +-> STRING &
  trimmed(" Ada ") = "Ada"
OPERATIONS
  // B machines have no ambient clock, filesystem, or environment I/O
  out <-- normalize_name(s) =
  PRE s : dom(trimmed)
  THEN
    out := trimmed(s)
  END
END
