<script lang="ts">
  type Endpoint = { host: string; port: number };
  const host = 'api.local';
  const port = 443;
  const endpoint: Endpoint = { host, port };

  function formatEndpoint({ host, port }: Endpoint): string {
    return `${host}:${port}`;
  }
</script>

<p>{formatEndpoint(endpoint)}</p>
