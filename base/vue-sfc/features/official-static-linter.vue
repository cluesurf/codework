<script setup lang="ts">
// eslint-plugin-vue reports no-unused-vars on temp and redundant boolean comparison on flag === true
function check(flag: boolean): boolean {
  const temp = 5
  return flag === true
}

const active = check(true)
</script>

<template>
  <p>{{ active }}</p>
</template>
