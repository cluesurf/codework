<script setup lang="ts">
import { ref, watch } from 'vue'

const targetTemp = ref(20)
const log = ref<string[]>([])

watch(
  targetTemp,
  (next, prev) => {
    log.value.push(`${prev}->${next}`)
  },
  { flush: 'sync' }
)

targetTemp.value = 22
targetTemp.value = 19
</script>

<template>
  <p>{{ log.join(', ') }}</p>
</template>
