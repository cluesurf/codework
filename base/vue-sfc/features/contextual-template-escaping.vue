<script setup lang="ts">
const untrusted = '<script>alert(1)</script>'
const safeHref = (url: string) => (/^https?:\/\//i.test(url) ? url : '#')
</script>

<template>
  <p>{{ untrusted }}</p>
  <a :href="safeHref(untrusted)">Profile</a>
</template>
