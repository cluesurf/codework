<script setup lang="ts">
// Double an integer input
function doubleValue(n: number): number {
  return 2 * n // multiply by 2
}

const result = doubleValue(6)
</script>

<template>
  <p>{{ result }}</p>
</template>
