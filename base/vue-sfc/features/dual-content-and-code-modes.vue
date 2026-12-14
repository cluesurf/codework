<script setup lang="ts">
const items = ['Ada', 'Lin']
</script>

<template>
  <h2>Team</h2>
  <ul>
    <li v-for="item in items" :key="item">{{ item }}</li>
  </ul>
</template>
