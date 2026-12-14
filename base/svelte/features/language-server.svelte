<script lang="ts">
  // Hover greet or jump to definition via svelte-language-server
  function greet(name: string): string {
    return `Hello, ${name}!`;
  }

  const message = greet('Ada');
</script>

<p>{message}</p>
