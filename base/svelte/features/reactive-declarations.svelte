<script lang="ts">
  let price = $state(10);
  let quantity = $state(3);
  let total = $derived(price * quantity);

  quantity = 5;
</script>

<p>Total: {total}</p>
