// Step 1: Collect runtime branch profile (.ap) on the hot path:
// ark --enable-pgo-profiler=true --compiler-pgo-profiler-path=classify.ap classify.abc
// Step 2: Rebuild native AOT code guided by the recorded profile:
// ark_aot_compiler --compiler-pgo-profiler-path=classify.ap --aot-file=classify classify.abc

export function classify(x: number): string {
  if (x > 0) {
    return "fast";
  }
  return "slow";
}

function main(): void {
  let fastHits: number = 0;
  for (let index: number = 0; index < 10_000; index++) {
    if (classify(1) === "fast") {
      fastHits += 1;
    }
  }
  console.log(`${classify(1)} (${fastHits})`);
}

main();
