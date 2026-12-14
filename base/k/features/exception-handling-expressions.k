/ Ternary `@[fn;arg;handler]` evaluates `fn arg` and yields a value on error.
parseIntStrict:{[text]
  parsed:`I$text
  $[parsed~0N; '"invalid integer"; parsed]}

parseOrDefault:{[text;fallback]
  @[parseIntStrict; text; {[default;err] default}[fallback]]}

parseOrDefault["42";0]    / 42
parseOrDefault["bad";0]   / 0
