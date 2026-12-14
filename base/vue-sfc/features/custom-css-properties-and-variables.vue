<template>
  <section class="container">
    <span class="badge">Default</span>
    <div class="highlight">
      <span class="badge">Featured</span>
    </div>
  </section>
</template>

<style scoped>
.container {
  --accent: blue;
}
.highlight {
  --accent: #10b981;
}
.badge {
  color: var(--accent);
}
</style>
