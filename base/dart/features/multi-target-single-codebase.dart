// Compile one shared Dart source tree to native, JavaScript, and WebAssembly:
// dart compile exe greet.dart -o greet
// dart compile js greet.dart -o greet.js
// dart compile wasm greet.dart -o greet.wasm
String greet(String name) => 'Hello, $name!';

void main() {
  print(greet('Ada'));
}
