<script lang="ts">
  let name = $state('Ada');
  let active = $state(true);
</script>

{#snippet UserBadge(label: string, isActive: boolean)}
  <div class="badge" data-active={isActive}><span>{label}</span></div>
{/snippet}

{@render UserBadge(name, active)}
