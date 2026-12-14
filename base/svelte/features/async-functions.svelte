<script lang="ts">
  async function fetchGreeting(name: string): Promise<string> {
    await Promise.resolve();
    return `Hello, ${name}!`;
  }
</script>

{#await fetchGreeting('Ada') then message}
  <p>{message}</p>
{/await}
