<script setup lang="ts">
import { computed, ref } from 'vue'

const price = ref(10)
const quantity = ref(3)
const total = computed(() => price.value * quantity.value)

quantity.value = 5
</script>

<template>
  <p>{{ total }}</p>
</template>
