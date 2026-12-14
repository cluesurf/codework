Future<String> fetchGreeting(String name) async {
  final greeting = await Future<String>.value('Hello, $name!');
  return greeting;
}

Future<void> main() async {
  print(await fetchGreeting('Ada'));
}
