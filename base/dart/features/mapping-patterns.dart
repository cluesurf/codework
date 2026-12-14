int handle(Map<String, Object> event) => switch (event) {
      {'type': 'click', 'x': final int x} => x,
      _ => -1,
    };

void main() {
  print(handle({'type': 'click', 'x': 42, 'y': 9}));
  print(handle({'type': 'hover', 'x': 10}));
}
