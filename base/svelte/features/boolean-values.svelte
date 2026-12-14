<script lang="ts">
  const isReady: boolean = true;
  const hasError: boolean = false;
  const ok = isReady && !hasError;
  const fail = !isReady || hasError;
</script>

<p>ok={ok}, fail={fail}</p>
