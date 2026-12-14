<script setup lang="ts">
const words = ['ant', 'bear', 'cat']
let totalLength = 0
for (const word of words) {
  totalLength += word.length
}
</script>

<template>
  <ul>
    <li v-for="word in words" :key="word">{{ word }}</li>
  </ul>
  <p>Total: {{ totalLength }}</p>
</template>
