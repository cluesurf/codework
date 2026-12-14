export const binaryFortyTwo: i32 = 0b101010;
export const octalFortyTwo: i32 = 0o52;
export const hexFortyTwo: i32 = 0x2A;

export function allEqualFortyTwo(): bool {
  return binaryFortyTwo == 42 && octalFortyTwo == 42 && hexFortyTwo == 42;
}

assert(allEqualFortyTwo());
