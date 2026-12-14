<template>
  <div class="card-shell">
    <article class="card">
      <div>Summary</div>
      <div>Details</div>
    </article>
  </div>
</template>

<style scoped>
.card-shell {
  container-name: card;
  container-type: inline-size;
}
.card {
  display: grid;
  grid-template-columns: 1fr;
}
@container card (min-width: 400px) {
  .card {
    grid-template-columns: 1fr 1fr;
  }
}
</style>
