<script setup>
let slot = 10
const numericSum = slot + 5
slot = 'ten'
const textLength = slot.length
</script>

<template>
  <p>{{ numericSum }} / {{ textLength }}</p>
</template>
