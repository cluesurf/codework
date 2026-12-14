<script setup lang="ts">
import { inject, provide, type InjectionKey } from 'vue'

const allocatorKey: InjectionKey<(name: string) => string> = Symbol('allocator')
let allocations = 0

provide(allocatorKey, (name: string) => {
  allocations += 1
  return `tag:${name}#${allocations}`
})

function allocateTag(name: string): string {
  const alloc = inject(allocatorKey, (n: string) => n)
  return alloc(name)
}

const tag = allocateTag('user')
</script>

<template>
  <p>{{ tag }}</p>
</template>
