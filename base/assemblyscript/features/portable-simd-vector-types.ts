// Compile with: asc portable-simd-vector-types.ts --enable simd
export function addVectors(): Array<f32> {
  const left: v128 = f32x4(1.0, 2.0, 3.0, 4.0);
  const right: v128 = f32x4(5.0, 6.0, 7.0, 8.0);
  const sum: v128 = f32x4.add(left, right);
  return [
    f32x4.extract_lane(sum, 0),
    f32x4.extract_lane(sum, 1),
    f32x4.extract_lane(sum, 2),
    f32x4.extract_lane(sum, 3),
  ];
}

const lanes = addVectors();
assert(lanes[0] == 6.0 && lanes[1] == 8.0 && lanes[2] == 10.0 && lanes[3] == 12.0);
