<script lang="ts">
  const temp = 22;
  const tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold';
</script>

<p>Tier: {tier}</p>
