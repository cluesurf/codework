<script setup lang="ts">
interface User {
  profile?: { city?: string }
}

const user: User = {}
const city = user?.profile?.city ?? 'unknown'
</script>

<template>
  <p>{{ city }}</p>
</template>
