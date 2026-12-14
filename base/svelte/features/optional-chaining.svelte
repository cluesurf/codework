<script lang="ts">
  type User = { profile?: { city?: string } };
  const guest: User = {};
  const city = guest.profile?.city ?? 'unknown';
</script>

<p>City: {city}</p>
