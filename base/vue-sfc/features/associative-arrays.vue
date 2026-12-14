<script setup lang="ts">
const scores: Record<string, number> = { ada: 95, lin: 88, sam: 91 }
scores['lin'] = 92
const linScore = scores['lin']
</script>

<template>
  <p>{{ linScore }}</p>
</template>
