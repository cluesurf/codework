function sanitizeHref(url) {
  return /^https?:/i.test(url) ? url : '#blocked'
}

// JSX text expressions auto-escape HTML tags, while href guards unsafe URL schemes.
export function SafeCard({ untrusted = '<script>alert(1)</script>', link = 'javascript:alert(1)' }) {
  return (
    <article>
      <p>{untrusted}</p>
      <a href={sanitizeHref(link)}>Open link</a>
    </article>
  )
}
