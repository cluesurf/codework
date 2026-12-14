MODULE ImportAliases;
  IMPORT
    Json := JsonParser,
    Toml := TomlParser;

  PROCEDURE ParseBoth* (IN rawJson, rawToml: ARRAY OF CHAR; OUT ok: BOOLEAN);
  BEGIN
    ok := Json.Parse(rawJson) & Toml.Parse(rawToml)
  END ParseBoth;

END ImportAliases.
