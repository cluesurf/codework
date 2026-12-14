<script setup lang="ts">
function sumThree(first: number, second: number, third: number): number {
  return first + second + third
}

const numbers: [number, number, number] = [4, 5, 6]
const total = sumThree(...numbers)
</script>

<template>
  <p>{{ total }}</p>
</template>
