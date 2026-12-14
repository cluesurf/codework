<script setup lang="ts">
const primes = [2, 3, 5, 7, 11]
const summary: [number, number, number] = [primes.length, primes[0], primes[primes.length - 1]]
</script>

<template>
  <p>({{ summary.join(', ') }})</p>
</template>
