<script lang="ts">
  function formatStatus(name: string, unreadCount: number): string {
    return `Hello, ${name} (${unreadCount} unread)`;
  }
</script>

<p>{formatStatus('Ada', 3)}</p>
