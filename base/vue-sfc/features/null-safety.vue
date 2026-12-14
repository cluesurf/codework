<script setup lang="ts">
function findCity(code: string): string | null {
  return code === 'BKY' ? 'Berkeley' : null
}

const knownCity = findCity('BKY') ?? 'unknown'
const missingCity = findCity('ZZZ') ?? 'unknown'
</script>

<template>
  <p>{{ knownCity }} / {{ missingCity }}</p>
</template>
