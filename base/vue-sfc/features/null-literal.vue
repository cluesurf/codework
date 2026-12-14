<script setup lang="ts">
const nickname: string | null = null

function displayName(value: string | null): string {
  return value === null ? 'guest' : value
}

const label = displayName(nickname)
</script>

<template>
  <p>{{ label }}</p>
</template>
