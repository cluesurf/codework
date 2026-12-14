<script setup lang="ts">
import { ref, watchEffect } from 'vue'

const running = ref(true)
const ticks = ref(0)

watchEffect((onCleanup) => {
  if (!running.value) return
  const timer = setInterval(() => { ticks.value += 1 }, 1000)
  onCleanup(() => clearInterval(timer))
})
</script>

<template>
  <button @click="running = !running">{{ running ? 'Stop' : 'Start' }} ({{ ticks }})</button>
</template>
