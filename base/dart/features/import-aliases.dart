import 'json_parser.dart' as json_parser;
import 'toml_parser.dart' as toml_parser;

void main() {
  final parseJson = json_parser.parse;
  final parseToml = toml_parser.parse;
  print(parseJson('{}'));
  print(parseToml('a = 1'));
}
