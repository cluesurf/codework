export function resolveTimeout(timeout) {
  return timeout ?? 30
}

export function TimeoutRow() {
  return (
    <output>
      {`${resolveTimeout(null)}, ${resolveTimeout(0)}, ${resolveTimeout(10)}`}
    </output>
  )
}
