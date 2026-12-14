<script>
  let { title, constraint, rows = [], codeSnippet, formula } = $props();
</script>

<article class="benchmark-card">
  <header>
    <h1>{title}</h1>
    <p class="constraint">{constraint}</p>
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
      {#each rows as row (row.language)}
        <tr>
          <td>{row.language}</td>
          <td class="numeric">{row.medianMicroseconds.toLocaleString("en-US")}</td>
          <td class="numeric">{row.peakMemoryKilobytes.toLocaleString("en-US")}</td>
          <td>{row.status}</td>
        </tr>
      {/each}
    </tbody>
  </table>
  <pre class="benchmark-code"><code>{codeSnippet}</code></pre>
  <p class="benchmark-math">
    <math display="block">
      <mtext>{formula}</mtext>
    </math>
  </p>
</article>

<style>
  .benchmark-table {
    width: 100%;
    border-collapse: collapse;
  }
  .numeric {
    text-align: right;
    font-variant-numeric: tabular-nums;
  }
</style>
