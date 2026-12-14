@deterministic
cell normalize_name(s: String) -> String / {}
  return trim(s)
end

cell main() -> String / {}
  return normalize_name(" Ada ")
end
