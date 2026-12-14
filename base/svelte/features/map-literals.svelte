<script lang="ts">
  const ports: Record<string, number> = {
    http: 80,
    https: 443,
    ssh: 22
  };
</script>

<p>HTTPS: {ports['https']}</p>
