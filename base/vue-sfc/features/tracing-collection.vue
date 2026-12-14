<script setup lang="ts">
interface Node { name: string; next: Node | null }

const tail: Node = { name: 'tail', next: null }
const middle: Node = { name: 'middle', next: tail }
const head: Node = { name: 'head', next: middle }

function createOrphanCycle(): void {
  const orphanA: Node = { name: 'orphanA', next: null }
  const orphanB: Node = { name: 'orphanB', next: orphanA }
  orphanA.next = orphanB
}
createOrphanCycle()
</script>

<template>
  <p>{{ head.name }} -> {{ head.next?.name }} -> {{ head.next?.next?.name }}</p>
</template>
