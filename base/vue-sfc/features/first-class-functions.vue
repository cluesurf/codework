<script setup lang="ts">
const addOne = (x: number) => x + 1
const square = (x: number) => x * x
const operations = [addOne, square]
const result = operations.reduce((acc, fn) => fn(acc), 3)
</script>

<template>
  <p>{{ result }}</p>
</template>
