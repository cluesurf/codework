<script setup lang="ts">
const base = 10

function addBase(x: number): number {
  return x + base
}

function runCaller(): number {
  const base = 100
  return addBase(5)
}

const result = runCaller()
</script>

<template>
  <p>{{ result }}</p>
</template>
