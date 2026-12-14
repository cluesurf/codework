<script setup lang="ts">
const $count = 2
const scores = [10, 20]
const meta = { active: 1 }
const combined = $count + scores.length
</script>

<template>
  <div :data-active="meta.active" @click="$emit('select', combined)">
    <slot name="summary">{{ combined }}</slot>
  </div>
</template>
