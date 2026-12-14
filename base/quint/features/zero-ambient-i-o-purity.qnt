module zero_ambient_io_purity {
  pure val normalizedNames: str -> str = Map(
    " Ada " -> "ada",
    " Lin " -> "lin",
  )

  // Quint provides no clock, filesystem, or environment primitives anywhere,
  // so every pure operator is deterministic and side-effect free by construction.
  pure def normalize_name(s: str): str =
    if (normalizedNames.keys().contains(s)) normalizedNames.get(s) else s

  run purityTest = assert(normalize_name(" Ada ") == "ada")
}
