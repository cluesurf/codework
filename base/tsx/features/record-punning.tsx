export interface Endpoint {
  readonly host: string;
  readonly port: number;
}

export function formatEndpoint(endpoint: Endpoint): string {
  const { host, port } = endpoint;
  return `${host}:${port}`;
}

const host = "api.local";
const port = 443;
export const endpoint: Endpoint = { host, port };

console.log(formatEndpoint(endpoint));
