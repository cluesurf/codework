const ALLOWED_SCHEMES = new Set(["https:", "http:", "mailto:"]);

export function sanitizeHref(candidate: string): string {
  try {
    const parsed = new URL(candidate, "https://example.invalid");
    return ALLOWED_SCHEMES.has(parsed.protocol) ? candidate : "#blocked";
  } catch {
    return "#blocked";
  }
}

export function SafeNotice({ message, href }: { message: string; href: string }) {
  // JSX auto-escapes text children while `sanitizeHref` blocks `javascript:` URLs in href context.
  return (
    <div>
      <p>{message}</p>
      <a href={sanitizeHref(href)}>Open link</a>
    </div>
  );
}

export const preview = (
  <SafeNotice message="<script>alert(1)</script>" href="javascript:alert(1)" />
);
console.log(sanitizeHref("javascript:alert(1)"), sanitizeHref("https://code.surf"));
