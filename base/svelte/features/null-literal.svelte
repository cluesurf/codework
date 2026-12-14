<script lang="ts">
  let nickname: string | null = null;

  function displayName(name: string | null): string {
    return name === null ? 'guest' : name;
  }
</script>

<p>{displayName(nickname)}</p>
