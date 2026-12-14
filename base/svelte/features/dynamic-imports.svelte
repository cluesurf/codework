<script lang="ts">
  async function formatValue(kind: 'json' | 'yaml', x: unknown): Promise<string> {
    const mod = kind === 'json' ? await import('./json') : await import('./yaml');
    return mod.render(x);
  }

  const output = formatValue('json', { ok: true });
</script>

{#await output then text}<pre>{text}</pre>{/await}
