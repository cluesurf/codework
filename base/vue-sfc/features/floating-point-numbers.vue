<script setup lang="ts">
function circleArea(radius: number): number {
  return 3.141592653589793 * radius * radius
}

const area = circleArea(2.5)
const posInfinity = 1.0 / 0.0
const notANumber = 0.0 / 0.0
const nanDiffers = notANumber !== notANumber
</script>

<template>
  <p>{{ area }} | {{ posInfinity }} | {{ nanDiffers }}</p>
</template>
