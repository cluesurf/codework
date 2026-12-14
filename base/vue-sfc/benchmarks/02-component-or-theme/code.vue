<script setup lang="ts">
export interface BenchmarkRun {
  language: string;
  medianMicroseconds: number;
  status: "pass" | "fail";
}

withDefaults(
  defineProps<{
    runs: BenchmarkRun[];
    theme?: "light" | "dark";
  }>(),
  { theme: "light" }
);
</script>

<template>
  <section class="run-panel" :data-theme="theme" :data-state="runs.length === 0 ? 'empty' : 'populated'">
    <div v-if="runs.length === 0" class="empty-state">
      <span>No benchmark runs recorded</span>
      <span class="status-badge" data-status="empty">empty</span>
    </div>
    <ul v-else class="run-list">
      <li v-for="run in runs" :key="run.language" class="run-item">
        <span>{{ run.language }}</span>
        <span class="numeric">{{ run.medianMicroseconds.toLocaleString("en-US") }} us</span>
        <span class="status-badge" :data-status="run.status">{{ run.status }}</span>
      </li>
    </ul>
  </section>
</template>

<style scoped>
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
