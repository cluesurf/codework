<script lang="ts">
  function findCity(code: string): string | undefined {
    return code === 'BKY' ? 'Berkeley' : undefined;
  }

  const known = findCity('BKY') ?? 'unknown';
  const missing = findCity('ZZZ') ?? 'unknown';
</script>

<p>{known} / {missing}</p>
