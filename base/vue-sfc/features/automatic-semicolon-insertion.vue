<script setup lang="ts">
function formatTotal(price: number, tax: number): number {
  const subtotal = price
  const total = subtotal + tax
  return total
}

const amount = formatTotal(40, 5)
</script>

<template>
  <p>{{ amount }}</p>
</template>
