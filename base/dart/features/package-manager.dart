// pubspec.yaml:
// name: hello_demo
// environment:
//   sdk: ^3.6.0
// Resolve dependencies and build with:
// dart pub get && dart compile exe bin/hello_demo.dart

String greet(String packageName) => 'Built $packageName';

void main() {
  print(greet('hello-demo'));
}
