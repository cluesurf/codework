<script setup lang="ts">
const explicitZero: number | null = 0
const absentTimeout: number | null = null

const keptZero = explicitZero ?? 30
const defaulted = absentTimeout ?? 30
</script>

<template>
  <p>{{ keptZero }} / {{ defaulted }}</p>
</template>
