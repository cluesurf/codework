<script setup lang="ts">
const user = {
  name: 'Ada',
  role: 'admin',
  greet() {
    return `Hello, ${this.name}`
  }
}

const greeting = user.greet()
</script>

<template>
  <p>{{ greeting }}</p>
</template>
