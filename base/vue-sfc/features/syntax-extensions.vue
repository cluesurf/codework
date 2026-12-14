<script setup lang="ts">
import { ref, type Directive } from 'vue'

const total = ref(0)
const vRepeat: Directive<HTMLElement, { times: number; body: () => void }> = {
  mounted(_el, binding) {
    for (let i = 0; i < binding.value.times; i++) {
      binding.value.body()
    }
  }
}
</script>

<template>
  <p v-repeat="{ times: 3, body: () => { total += 1 } }">{{ total }}</p>
</template>
