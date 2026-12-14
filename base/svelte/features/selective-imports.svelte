<script lang="ts">
  import { min, max } from './stats';

  const low = min(3, 7);
  const high = max(3, 7);
</script>

<p>{low}..{high}</p>
