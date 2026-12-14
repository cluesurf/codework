<script lang="ts">
  const log: string[] = [];

  function recordSign(n: number, out: string[]): void {
    if (n > 0) {
      out.push('pos');
    } else if (n === 0) {
      out.push('zero');
    } else {
      out.push('neg');
    }
  }

  recordSign(5, log);
  recordSign(0, log);
  recordSign(-2, log);
</script>

<p>{log.join(', ')}</p>
