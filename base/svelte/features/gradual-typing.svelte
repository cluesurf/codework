<script lang="ts">
  function loadRaw(flag: boolean): any {
    return flag ? 21 : 'bad';
  }

  function doubleCount(n: number): number {
    if (typeof n !== 'number') throw new TypeError('expected number');
    return n * 2;
  }

  const valid = doubleCount(loadRaw(true));
</script>

<p>{valid}</p>
