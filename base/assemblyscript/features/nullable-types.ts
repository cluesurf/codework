export function findNick(id: i32): string | null {
  return id == 1 ? "ada" : null;
}

export function nickLength(id: i32): i32 {
  const nickname: string | null = findNick(id);
  if (nickname === null) {
    return 0;
  }
  return nickname.length;
}

assert(nickLength(1) == 3);
assert(nickLength(9) == 0);
