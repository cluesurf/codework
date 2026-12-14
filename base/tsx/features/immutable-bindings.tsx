export const port = 8080;
export const nextPort = port + 1;

// Reassigning a `const` binding is rejected statically by TypeScript:
// port = 9090; // TS2588: Cannot assign to 'port' because it is a constant.

export function PortReadout() {
  return (
    <dl>
      <dt>Current</dt>
      <dd>{port}</dd>
      <dt>Next</dt>
      <dd>{nextPort}</dd>
    </dl>
  );
}

console.log(port, nextPort);
