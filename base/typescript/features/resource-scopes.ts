/// <reference lib="esnext.disposable" />

export class MockLock implements Disposable {
  constructor(private readonly log: string[]) {
    this.log.push('acquired')
  }

  [Symbol.dispose](): void {
    this.log.push('released')
  }
}

export function runInScope(shouldThrow: boolean): string[] {
  const log: string[] = []
  try {
    using _lock = new MockLock(log)
    if (shouldThrow) {
      throw new Error('abort')
    }
    log.push('work')
  } catch {
    // Release already ran when exiting the `using` block.
  }
  return log
}

console.log(runInScope(false))
console.log(runInScope(true))
