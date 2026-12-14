---- MODULE ImportAliases ----
JsonParser == INSTANCE JsonParserModule
TomlParser == INSTANCE TomlParserModule

ParseJson(text) == JsonParser!Parse(text)
ParseToml(text) == TomlParser!Parse(text)

ParseBoth(j, t) == <<ParseJson(j), ParseToml(t)>>
====
