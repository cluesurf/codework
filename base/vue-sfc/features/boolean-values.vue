<script setup lang="ts">
const isReady: boolean = true
const hasError: boolean = false

const ok = isReady && !hasError
const failed = !isReady || hasError
</script>

<template>
  <p>{{ ok }} / {{ failed }}</p>
</template>
