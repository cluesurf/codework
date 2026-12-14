<script setup lang="ts">
function formatStatus(name: string, unreadCount: number): string {
  return `Hello, ${name} (${unreadCount} unread)`
}

const status = formatStatus('Ada', 3)
</script>

<template>
  <p>{{ status }}</p>
</template>
