import { evaluateLine } from "./code";

export function _start(): void {
  const valid = evaluateLine("(let x 10 (+ x (call clamp 15 0 12)))");
  assert(valid.ok && Math.abs(valid.value - 22.0) < 1e-6);

  const divZero = evaluateLine("(/ 1 0)");
  assert(!divZero.ok && divZero.errorTag == "division_by_zero");

  const unbound = evaluateLine("(+ y 1)");
  assert(!unbound.ok && unbound.errorTag == "unbound_variable");
}
