import Main.JsonParser.parse as parseJson;
import Main.TomlParser.parse as parseToml;

class JsonParser {
    public static function parse(input:String):String {
        return input == "{}" ? "json_ok" : "json_err";
    }
}

class TomlParser {
    public static function parse(input:String):String {
        return input.indexOf("=") >= 0 ? "toml_ok" : "toml_err";
    }
}

class Main {
    static function main() {
        trace(parseJson("{}"));
        trace(parseToml("a = 1"));
    }
}
