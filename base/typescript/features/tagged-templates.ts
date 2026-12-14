function escapeHtml(strings: TemplateStringsArray, ...values: unknown[]): string {
  return strings.reduce((result, part, index) => {
    const raw = index < values.length ? String(values[index]) : ''
    const safe = raw.replaceAll('<', '&lt;').replaceAll('>', '&gt;')
    return result + part + safe
  }, '')
}

const untrusted = '<script>'
console.log(escapeHtml`<p>${untrusted}</p>`)
