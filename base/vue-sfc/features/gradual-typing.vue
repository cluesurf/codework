<script setup lang="ts">
function loadRaw(flag: boolean): any {
  return flag ? 21 : 'bad'
}

function doubleCount(n: number): number {
  if (typeof n !== 'number') {
    throw new TypeError('Expected integer count')
  }
  return n * 2
}

const doubled = doubleCount(loadRaw(true))
</script>

<template>
  <p>{{ doubled }}</p>
</template>
