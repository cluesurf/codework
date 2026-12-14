<script setup lang="ts">
const numbers = [1, 2, 3]
const doubled = numbers.map((n) => n * 2)
const sum = doubled.reduce((acc, n) => acc + n, 0)
</script>

<template>
  <p>{{ sum }}</p>
</template>
