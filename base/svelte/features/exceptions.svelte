<script lang="ts">
  function parsePositive(text: string): number {
    const n = Number(text);
    if (!Number.isFinite(n) || n <= 0) throw new Error('non-positive');
    return n;
  }

  function safeParse(text: string): number {
    try {
      return parsePositive(text);
    } catch {
      return 0;
    }
  }
</script>

<p>{safeParse('-4')} / {safeParse('12')}</p>
