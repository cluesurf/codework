<script setup lang="ts">
function greet(name: string, punctuation = '!'): string {
  return `Hello, ${name}${punctuation}`
}

const defaultGreeting = greet('Ada')
const customGreeting = greet('Ada', '?')
</script>

<template>
  <p>{{ defaultGreeting }} {{ customGreeting }}</p>
</template>
