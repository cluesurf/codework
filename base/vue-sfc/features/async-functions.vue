<script setup lang="ts">
async function fetchGreeting(name: string): Promise<string> {
  const resolved = await Promise.resolve(name)
  return `Hello, ${resolved}!`
}

const greeting = await fetchGreeting('Ada')
</script>

<template>
  <p>{{ greeting }}</p>
</template>
