<script lang="ts">
  let running = $state(true);
  let ticks = $state(0);

  $effect(() => {
    if (!running) return;
    const id = setInterval(() => { ticks += 1; }, 1000);
    return () => clearInterval(id);
  });
</script>

<button onclick={() => running = !running}>{running ? 'Stop' : 'Start'} ({ticks})</button>
