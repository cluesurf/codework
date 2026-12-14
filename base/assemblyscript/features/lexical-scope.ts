const base: i32 = 10;

export function addBase(value: i32): i32 {
  return value + base;
}

export function callWithShadowedBase(): i32 {
  const base: i32 = 100;
  assert(base == 100);
  return addBase(5);
}

assert(callWithShadowedBase() == 15);
