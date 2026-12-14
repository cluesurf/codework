import 'dart:typed_data';

double sumView(Float64List buffer) {
  var total = 0.0;
  for (var index = 0; index < buffer.length; index++) {
    total += buffer[index];
  }
  return total;
}

void main() {
  final backing = Float64List.fromList([1.5, 2.5, 3.0, 4.0]);
  final view = Float64List.sublistView(backing);
  print(sumView(view));
}
