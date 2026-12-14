<script lang="ts">
  let nums = $state([3, 5, 7]);
  let divisor = $state(2);
  let matches = $derived(nums.filter((n) => n % divisor === 0));
</script>

{#each matches as match}
  <span>{match}</span>
{:else}
  <span>none</span>
{/each}
