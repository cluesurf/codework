<script lang="ts">
  const untrusted = '<script>alert(1)<\/script>';
  const rawUrl = 'javascript:alert(1)';
  const safeHref = rawUrl.startsWith('https://') ? rawUrl : '#';
</script>

<p>{untrusted}</p>
<a href={safeHref}>Link</a>
