<script setup lang="ts">
import { min, max } from './stats'

const smallest = min(3, 7)
const largest = max(3, 7)
// abs(-3) is an unbound-name error because abs was not imported
</script>

<template>
  <p>{{ smallest }} .. {{ largest }}</p>
</template>
