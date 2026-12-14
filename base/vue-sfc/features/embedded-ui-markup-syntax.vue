<script setup lang="ts">
const props = defineProps<{
  name: string
  active: boolean
}>()
</script>

<template>
  <div class="badge" :data-active="props.active">
    <span>{{ props.name }}</span>
  </div>
</template>
