<script lang="ts">
  // svelte-check / eslint-plugin-svelte flags unused temp and redundant flag === true
  function checkReady(flag: boolean): boolean {
    const temp = 5;
    return flag === true;
  }
</script>

<p>{checkReady(true)}</p>
