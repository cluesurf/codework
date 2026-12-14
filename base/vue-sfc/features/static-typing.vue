<script setup lang="ts">
function lineTotal(unitPrice: number, quantity: number): number {
  return unitPrice * quantity
}

const total: number = lineTotal(15, 3)
</script>

<template>
  <p>{{ total }}</p>
</template>
