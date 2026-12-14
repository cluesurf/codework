export function inspectPointerOffsets(): Array<i32> {
  const values = new Int32Array(4);
  values[0] = 10;
  values[1] = 20;
  values[2] = 30;
  values[3] = 40;

  const baseAddress: usize = values.dataStart;
  const stride: usize = sizeof<i32>();
  const thirdAddress: usize = baseAddress + 2 * stride;
  const fourthAddress: usize = baseAddress + 3 * stride;

  const thirdValue: i32 = load<i32>(thirdAddress);
  const elementSpan: i32 = <i32>((fourthAddress - baseAddress) / stride);
  return [thirdValue, elementSpan];
}

const result = inspectPointerOffsets();
assert(result[0] == 30 && result[1] == 3);
