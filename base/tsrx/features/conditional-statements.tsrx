export function record_sign(n: number, log: string[]): void {
  if (n > 0) {
    log.push('pos')
  } else if (n === 0) {
    log.push('zero')
  } else {
    log.push('neg')
  }
}

export function SignBadge({ n }: { n: number }) @{
  <>
    @if (n > 0) {
      <span>pos</span>
    } @else if (n === 0) {
      <span>zero</span>
    } @else {
      <span>neg</span>
    }
  </>
}

const out: string[] = []
record_sign(4, out)
record_sign(0, out)
record_sign(-9, out)
console.log(out)
