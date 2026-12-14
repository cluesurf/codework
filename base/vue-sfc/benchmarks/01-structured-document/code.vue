<script setup lang="ts">
export interface BenchmarkRow {
  language: string;
  medianMicroseconds: number;
  peakMemoryKilobytes: number;
  status: string;
}

defineProps<{
  title: string;
  constraint: string;
  rows: BenchmarkRow[];
  codeSnippet: string;
  formula: string;
}>();
</script>

<template>
  <article class="benchmark-card">
    <header>
      <h1>{{ title }}</h1>
      <p class="constraint">{{ constraint }}</p>
    </header>
    <table class="benchmark-table">
      <thead>
        <tr>
          <th>Language</th>
          <th class="numeric">Median (us)</th>
          <th class="numeric">Peak Memory (KB)</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="row in rows" :key="row.language">
          <td>{{ row.language }}</td>
          <td class="numeric">{{ row.medianMicroseconds.toLocaleString("en-US") }}</td>
          <td class="numeric">{{ row.peakMemoryKilobytes.toLocaleString("en-US") }}</td>
          <td>{{ row.status }}</td>
        </tr>
      </tbody>
    </table>
    <pre class="benchmark-code"><code>{{ codeSnippet }}</code></pre>
    <p class="benchmark-math">
      <math display="block">
        <mtext>{{ formula }}</mtext>
      </math>
    </p>
  </article>
</template>

<style scoped>
.benchmark-table {
  width: 100%;
  border-collapse: collapse;
}
.numeric {
  text-align: right;
  font-variant-numeric: tabular-nums;
}
</style>
