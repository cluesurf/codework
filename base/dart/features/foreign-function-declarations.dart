import 'dart:ffi';

typedef _NativeAbs = Int32 Function(Int32);
typedef _DartAbs = int Function(int);

final _DartAbs cAbs = DynamicLibrary.process()
    .lookupFunction<_NativeAbs, _DartAbs>('abs');

void main() {
  print(cAbs(-42));
  print(cAbs(17));
}
