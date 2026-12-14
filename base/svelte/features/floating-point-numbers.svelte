<script lang="ts">
  function circleArea(radius: number): number {
    return 3.141592653589793 * radius * radius;
  }

  const area = circleArea(2.5);
  const inf = 1.0 / 0.0;
  const nan = 0.0 / 0.0;
</script>

<p>{area} | {inf} | {Number.isNaN(nan)}</p>
