mixin Timestamped {
  String tag(String text) => '[2026] $text';
}

class Note with Timestamped {}

class Alert with Timestamped {}

void main() {
  print(Note().tag('hello'));
  print(Alert().tag('disk'));
}
