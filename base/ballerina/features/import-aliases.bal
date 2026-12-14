import ballerina/io;
import myorg/json_parser as jsonParser;
import myorg/toml_parser as tomlParser;

public function main() {
    string jsonResult = jsonParser:parse("{}");
    string tomlResult = tomlParser:parse("a = 1");
    io:println(jsonResult);
    io:println(tomlResult);
}
