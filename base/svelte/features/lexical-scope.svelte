<script lang="ts">
  const base = 10;

  function addBase(x: number): number {
    return x + base;
  }

  function caller(): number {
    const base = 100;
    return base > 0 ? addBase(5) : 0;
  }
</script>

<p>{caller()}</p>
