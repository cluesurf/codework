export type ReadOnly<T> = {
  readonly [K in keyof T]: T[K];
};

export type Endpoint = ReadOnly<{ host: string; port: number }>;

export const server: Endpoint = { host: "localhost", port: 8080 };

// server.port = 9090 -> compile-time error: Cannot assign to 'port' because it is read-only.
console.log(`${server.host}:${server.port}`);
