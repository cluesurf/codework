<script lang="ts">
  function greet(name: string, punctuation = '!'): string {
    return `Hello, ${name}${punctuation}`;
  }
</script>

<p>{greet('Ada')} / {greet('Ada', '?')}</p>
