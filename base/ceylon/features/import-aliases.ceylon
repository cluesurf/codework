import jsonParser { parseJson = parse }
import tomlParser { parseToml = parse }

shared void run() {
    print(parseJson("{}"));
    print(parseToml("a = 1"));
}
