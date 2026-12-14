export function sumView(buffer: Float64Array): f64 {
  let total: f64 = 0.0;
  for (let index: i32 = 0; index < buffer.length; index++) {
    total += buffer[index];
  }
  return total;
}

const view = new Float64Array(4);
view[0] = 1.5;
view[1] = 2.5;
view[2] = 3.0;
view[3] = 4.0;
assert(sumView(view) == 11.0);
