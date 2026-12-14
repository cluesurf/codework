// pubspec.yaml declares executables: { greet-cli: greet_cli }
// Build standalone executable with: dart compile exe bin/greet_cli.dart -o build/greet-cli

String formatGreeting(String name) => 'Hello, $name!';

void main(List<String> arguments) {
  final target = arguments.isEmpty ? 'Ada' : arguments.first;
  print(formatGreeting(target));
}
