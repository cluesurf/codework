// Transpile typed Dart to readable JavaScript:
// dart compile js greet.dart -o greet.js
String greet(String name) => 'Hello, $name!';

void main() {
  print(greet('Ada'));
}
