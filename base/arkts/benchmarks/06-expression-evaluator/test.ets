import { evaluateLine, EvalOutcome } from "./code";

function main(): void {
  const samples: string[] = [
    "(let x 10 (+ x (call clamp 15 0 12)))",
    "(/ 1 0)",
    "(+ y 1)",
  ];
  for (let index: int = 0; index < samples.length; index++) {
    const outcome: EvalOutcome = evaluateLine(samples[index]);
    if (outcome.ok) {
      const normalized: double = outcome.value === 0.0 ? 0.0 : outcome.value;
      const formatted: string = normalized.toFixed(6);
      console.log(`ok ${formatted === "-0.000000" ? "0.000000" : formatted}`);
    } else {
      console.log(`error ${outcome.errorTag}`);
    }
  }
}
