<script setup lang="ts">
function recordSign(n: number, log: string[]): void {
  if (n > 0) {
    log.push('pos')
  } else if (n === 0) {
    log.push('zero')
  } else {
    log.push('neg')
  }
}

const entries: string[] = []
recordSign(5, entries)
recordSign(0, entries)
recordSign(-2, entries)
</script>

<template>
  <p>{{ entries.join(', ') }}</p>
</template>
