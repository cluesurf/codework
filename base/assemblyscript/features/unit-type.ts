// AssemblyScript uses `void` for zero-result procedures and a single-member
// enum when a unit value must be captured and compared directly.
export enum Unit {
  Value,
}

let pingCount: i32 = 0;

export function recordPing(): Unit {
  pingCount += 1;
  return Unit.Value;
}

export function completeSideEffect(): void {
  pingCount += 1;
}

export function verifyUnit(): bool {
  const done: Unit = recordPing();
  completeSideEffect();
  return done == Unit.Value && pingCount == 2;
}

assert(verifyUnit());
