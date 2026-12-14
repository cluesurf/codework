<script lang="ts">
  const items = ['Ada', 'Lin'];
</script>

<h2>Members</h2>
<ul>
  {#each items as item}
    <li>{item}</li>
  {/each}
</ul>
