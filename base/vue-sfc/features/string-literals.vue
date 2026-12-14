<script setup lang="ts">
const greeting = 'Hello, "world"\n'
const endsWithLineFeed = greeting.endsWith('\n')
</script>

<template>
  <pre :data-newline="endsWithLineFeed">{{ greeting }}</pre>
</template>
