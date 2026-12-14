export const level = "outer";

export function observeTemporalDeadZone(): { earlyError: string; afterInit: string } {
  let earlyError = "";
  try {
    const readEarly = (): string => level;
    readEarly();
  } catch (error) {
    earlyError = (error as Error).name;
  }
  const level = "inner";
  return { earlyError, afterInit: level };
}

console.log(level, observeTemporalDeadZone());
