<script setup lang="ts">
function firstOrDefault<T>(items: T[], fallback: T): T {
  return items.length > 0 ? items[0] : fallback
}

const firstNumber = firstOrDefault([10, 20], 0)
const firstLabel = firstOrDefault<string>([], 'none')
</script>

<template>
  <p>{{ firstNumber }} / {{ firstLabel }}</p>
</template>
