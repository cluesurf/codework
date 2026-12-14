<script setup lang="ts">
function clamp(value: number, low: number, high: number): number {
  if (value < low) {
    return low
  }
  if (value > high) {
    return high
  }
  return value
}

const bounded = clamp(15, 0, 10)
</script>

<template>
  <p>{{ bounded }}</p>
</template>
