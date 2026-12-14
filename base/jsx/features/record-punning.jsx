export function buildEndpoint() {
  const host = 'api.local'
  const port = 443
  const endpoint = { host, port }
  const { host: resolvedHost, port: resolvedPort } = endpoint
  return { host: resolvedHost, port: resolvedPort }
}

export function EndpointBadge({ host, port }) {
  return <code>{`${host}:${port}`}</code>
}
