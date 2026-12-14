<script setup lang="ts">
import { ref } from 'vue'

const rendered = ref('')

async function formatValue(kind: 'json' | 'yaml', value: unknown): Promise<string> {
  const mod = kind === 'json' ? await import('./json') : await import('./yaml')
  rendered.value = mod.render(value)
  return rendered.value
}
</script>

<template>
  <button @click="formatValue('json', { ok: true })">Render</button>
  <pre>{{ rendered }}</pre>
</template>
