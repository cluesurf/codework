import { greeting } from "./code";

export function run(): string {
  return greeting();
}

export function _start(): void {
  const message = run();
  assert(message == "Hello, world!");
}
