type Result<T, E> = { ok: true; value: T } | { ok: false; error: E }

function parsePort(raw: string): Result<number, string> {
  const port = Number(raw)
  return Number.isInteger(port) && port > 0
    ? { ok: true, value: port }
    : { ok: false, error: 'invalid port' }
}

function checkPrivileged(port: number): Result<number, string> {
  return port < 1024 ? { ok: false, error: 'privileged port' } : { ok: true, value: port }
}

function openPort(raw: string): Result<number, string> {
  const parsed = parsePort(raw)
  if (!parsed.ok) return parsed
  return checkPrivileged(parsed.value)
}

console.log(openPort('8080'))
console.log(openPort('80'))
