<script setup lang="ts">
// @vue/compiler-sfc transpiles Vue SFC + TypeScript into standard JavaScript render code
function greet(name: string): string {
  return `Hello, ${name}!`
}

const greeting = greet('Ada')
</script>

<template>
  <p>{{ greeting }}</p>
</template>
