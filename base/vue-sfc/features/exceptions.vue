<script setup lang="ts">
function parsePositive(text: string): number {
  const n = Number(text)
  if (!Number.isFinite(n) || n <= 0) {
    throw new RangeError('Input must be positive')
  }
  return n
}

function parseOrZero(text: string): number {
  try {
    return parsePositive(text)
  } catch {
    return 0
  }
}

const results = [parseOrZero('-4'), parseOrZero('12')]
</script>

<template>
  <p>{{ results.join(', ') }}</p>
</template>
