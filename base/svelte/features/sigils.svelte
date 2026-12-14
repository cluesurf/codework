<script lang="ts">
  import { writable } from 'svelte/store';

  const count = writable(2);
  let scores = $state([10, 20]);
  let meta = $state({ active: 1 });
  let total = $derived($count + scores.length);
</script>

<p>Total: {total} (active: {meta.active})</p>
