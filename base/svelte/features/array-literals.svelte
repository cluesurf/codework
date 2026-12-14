<script lang="ts">
  const primes = [2, 3, 5, 7, 11];
  const summary = [primes.length, primes[0], primes[primes.length - 1]];
</script>

<p>{summary.join(', ')}</p>
