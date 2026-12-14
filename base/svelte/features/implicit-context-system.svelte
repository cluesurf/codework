<script lang="ts">
  import { getContext, setContext } from 'svelte';

  type Allocator = (label: string) => string;
  let allocCount = $state(0);

  setContext<Allocator>('allocator', (label) => {
    allocCount += 1;
    return `${label}#${allocCount}`;
  });

  function allocateTag(name: string): string {
    const alloc = getContext<Allocator>('allocator');
    return alloc(name);
  }
</script>

<p>{allocateTag('badge')} (count: {allocCount})</p>
