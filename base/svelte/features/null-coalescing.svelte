<script lang="ts">
  const explicitZero: number | null = 0;
  const missing: number | null = null;
  const first = explicitZero ?? 30;
  const second = missing ?? 30;
</script>

<p>{first} / {second}</p>
