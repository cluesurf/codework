<script setup lang="ts">
const props = defineProps<{ a: number; b: number }>()

function addFast(a: number, b: number): number {
  return a + b
}

const sum = addFast(props.a, props.b)
</script>

<template lang="pug">
p.result {{ sum }}
</template>

<style lang="scss" scoped>
.result {
  font-weight: 600;
}
</style>
