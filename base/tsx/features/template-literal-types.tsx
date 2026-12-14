export type EventName = "click" | "focus";
export type EventKey<T extends string> = `on${Capitalize<T>}`;

export function registerEvent(key: EventKey<EventName>): string {
  return `registered ${key}`;
}

// registerEvent("onHover") -> compile-time error: "onHover" is not assignable to EventKey<EventName>.
console.log(registerEvent("onClick"));
console.log(registerEvent("onFocus"));
