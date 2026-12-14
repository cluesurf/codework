<div class="card-shell">
  <article class="card">
    <div>Column 1</div>
    <div>Column 2</div>
  </article>
</div>

<style>
  .card-shell { container: card / inline-size; }
  .card { display: grid; grid-template-columns: 1fr; }
  @container card (min-width: 400px) {
    .card { grid-template-columns: 1fr 1fr; }
  }
</style>
