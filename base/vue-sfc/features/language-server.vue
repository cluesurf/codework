<script setup lang="ts">
// @vue/language-server (Volar) resolves hover types and go-to-definition across script and template
function greet(name: string): string {
  return `Hello, ${name}!`
}

const message = greet('Ada')
</script>

<template>
  <p>{{ message }}</p>
</template>
