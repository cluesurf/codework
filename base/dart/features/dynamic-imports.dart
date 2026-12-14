import 'json.dart' deferred as json_formatter;
import 'yaml.dart' deferred as yaml_formatter;

Future<String> formatValue(String kind, Object value) async {
  if (kind == 'json') {
    await json_formatter.loadLibrary();
    return json_formatter.render(value);
  }
  await yaml_formatter.loadLibrary();
  return yaml_formatter.render(value);
}

Future<void> main() async {
  print(await formatValue('json', 7));
  print(await formatValue('yaml', 7));
}
