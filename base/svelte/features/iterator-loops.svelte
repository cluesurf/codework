<script lang="ts">
  const words = ['ant', 'bear', 'cat'];
  let totalLength = 0;
  for (const word of words) {
    totalLength += word.length;
  }
</script>

<p>Total length: {totalLength}</p>
