export function immutablePort() {
  const port = 8080
  const nextPort = port + 1
  // Reassigning a const binding throws TypeError at runtime:
  // port = 9090
  return { port, nextPort }
}

export function PortNotice() {
  const { port, nextPort } = immutablePort()
  return <span>{`${port} -> ${nextPort}`}</span>
}
