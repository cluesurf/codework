export const level: string = "outer";

export function inspectDeadZone(): [string, string] {
  let earlyError: string = "";
  try {
    const readEarly = (): string => level;
    earlyError = readEarly();
  } catch (error) {
    earlyError = (error as Error).name;
  }
  const level: string = "inner";
  return [earlyError, level];
}

console.log(level, inspectDeadZone());
