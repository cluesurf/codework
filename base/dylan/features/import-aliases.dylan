define module app
  use dylan;
  use json-parser, import: { parse => parse-json };
  use toml-parser, import: { parse => parse-toml };
end module;

// Inside module app:
let from-json = parse-json("{\"ok\":true}");
let from-toml = parse-toml("ok = true");
