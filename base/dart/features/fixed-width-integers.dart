import 'dart:typed_data';

void main() {
  final small = Int8List.fromList([127]);
  final port = Uint16List.fromList([65535]);
  final counter = Int64List.fromList([1000000000000]);

  print('Int8=${small[0]} (${Int8List.bytesPerElement} bytes)');
  print('Uint16=${port[0]} (${Uint16List.bytesPerElement} bytes)');
  print('Int64=${counter[0]} (${Int64List.bytesPerElement} bytes)');
}
