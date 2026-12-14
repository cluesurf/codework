<script setup lang="ts">
function factorial(n: number): number {
  return n <= 1 ? 1 : n * factorial(n - 1)
}

const FACTORIAL_6 = /* #__PURE__ */ factorial(6)
</script>

<template>
  <output data-static-hoisted="true">{{ FACTORIAL_6 }}</output>
</template>
