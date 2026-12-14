<script setup lang="ts">
function greet(name: string): string {
  return `Hello, ${name}!`
}
</script>

<template>
  <p>{{ greet('Ada') }}</p>
</template>
