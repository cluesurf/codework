<script setup lang="ts">
const props = defineProps<{
  grossAmount: number
  discountAmount: number
}>()
const emit = defineEmits<{
  'compute-net-total': [net: number]
}>()

const netTotal = props.grossAmount - props.discountAmount
emit('compute-net-total', netTotal)
</script>

<template>
  <section class="compute-net-total" :data-gross-amount="grossAmount" :data-discount-amount="discountAmount">
    {{ netTotal }}
  </section>
</template>
