<script setup lang="ts">
import { onMounted, ref } from 'vue'

const catalogRef = ref<HTMLElement | null>(null)
const summary = ref('')

onMounted(() => {
  const book = catalogRef.value?.querySelector('book')
  const title = book?.querySelector('title')?.textContent ?? ''
  summary.value = `${book?.getAttribute('id')}: ${title}`
})
</script>

<template>
  <div ref="catalogRef">
    <catalog version="1"><book id="b1"><title>Signals</title></book></catalog>
  </div>
  <p>{{ summary }}</p>
</template>
