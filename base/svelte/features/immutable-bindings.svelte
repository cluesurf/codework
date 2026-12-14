<script lang="ts">
  const port = 8080;
  const nextPort = port + 1;
  // port = 9090; // TypeError / compile error: cannot reassign const
</script>

<p>{port} -> {nextPort}</p>
