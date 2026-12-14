<script lang="ts">
  let callCounter = 0;

  function bumpSlot(counts: number[], getIndex: () => number): number[] {
    counts[getIndex()] += 5;
    return counts;
  }

  const updated = bumpSlot([10, 20, 30], () => {
    callCounter += 1;
    return 1;
  });
</script>

<p>{updated.join(', ')} (calls: {callCounter})</p>
