<script setup lang="ts">
const makeAdder = (step: number) => (value: number) => value + step
const addFive = makeAdder(5)
const result = addFive(7)
</script>

<template>
  <p>{{ result }}</p>
</template>
