<script lang="ts">
  function clamp(value: number, low: number, high: number): number {
    if (value < low) {
      return low;
    } else if (value > high) {
      return high;
    } else {
      return value;
    }
  }
</script>

<p>{clamp(15, 0, 10)}</p>
