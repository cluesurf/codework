<script>
  let { runs = [], theme = "light" } = $props();
</script>

{#snippet statusBadge(status)}
  <span class="status-badge" data-status={status}>{status}</span>
{/snippet}

<section class="run-panel" data-theme={theme} data-state={runs.length === 0 ? "empty" : "populated"}>
  {#each runs as run (run.language)}
    <div class="run-item">
      <span>{run.language}</span>
      <span class="numeric">{run.medianMicroseconds.toLocaleString("en-US")} us</span>
      {@render statusBadge(run.status)}
    </div>
  {:else}
    <div class="empty-state">
      <span>No benchmark runs recorded</span>
      {@render statusBadge("empty")}
    </div>
  {/each}
</section>

<style>
  .run-panel {
    --surface-background: #ffffff;
    --surface-subtle: #f4f4f5;
    --ink-primary: #18181b;
    background: var(--surface-background);
    color: var(--ink-primary);
    padding: 1rem;
  }

  .run-panel[data-theme="dark"] {
    --surface-background: #09090b;
    --surface-subtle: #18181b;
    --ink-primary: #fafafa;
  }

  .status-badge {
    padding: 0.125rem 0.5rem;
    border-radius: 4px;
    font-weight: 600;
  }
</style>
