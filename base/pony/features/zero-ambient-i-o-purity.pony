// Without an Env or capability parameter, Pony exposes no ambient clock,
// filesystem, or environment APIs inside this primitive.
primitive NameNormalizer
  fun normalize_name(source: String): String =>
    let trimmed: String ref = source.clone()
    trimmed.strip()
    trimmed.lower()

actor Main
  new create(env: Env) =>
    env.out.print(NameNormalizer.normalize_name(" Ada ")) // ada
