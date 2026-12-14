namespace JsonParser {
    function Parse(source : String) : String {
        return "json_ok";
    }
}

namespace TomlParser {
    function Parse(source : String) : String {
        return "toml_ok";
    }
}

namespace Example {
    import JsonParser.Parse as ParseJson;
    import TomlParser.Parse as ParseToml;

    @EntryPoint()
    function Main() : (String, String) {
        return (ParseJson("{}"), ParseToml("a = 1"));
    }
}
