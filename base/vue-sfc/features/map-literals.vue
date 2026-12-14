<script setup lang="ts">
const ports = { http: 80, https: 443, ssh: 22 }
const httpsPort = ports['https']
</script>

<template>
  <p>{{ httpsPort }}</p>
</template>
