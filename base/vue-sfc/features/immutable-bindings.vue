<script setup lang="ts">
const port = 8080
const nextPort = port + 1
// port = 9090 fails at compile time because const bindings cannot be reassigned
</script>

<template>
  <p>{{ port }} -> {{ nextPort }}</p>
</template>
