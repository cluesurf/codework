library "manual_deallocation";
import Cpp inline """
#include <cstdint>
int32_t* AllocateBuffer(int32_t count) { return new int32_t[count]; }
void FreeBuffer(int32_t* buffer) { delete[] buffer; }
int32_t* NullBuffer() { return nullptr; }
""";

fn SumHeapBuffer() -> i32 {
  var buffer: i32* = Cpp.AllocateBuffer(4);
  buffer[0] = 5;
  buffer[1] = 10;
  buffer[2] = 15;
  buffer[3] = 20;

  var total: i32 = 0;
  var index: i32 = 0;
  while (index < 4) {
    total += buffer[index];
    index += 1;
  }

  Cpp.FreeBuffer(buffer);
  buffer = Cpp.NullBuffer();
  return total;
}
