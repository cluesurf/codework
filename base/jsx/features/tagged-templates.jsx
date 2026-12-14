function escapeValue(value) {
  return String(value).replaceAll('<', '&lt;').replaceAll('>', '&gt;')
}

export function escapeHtml(parts, ...values) {
  return parts.reduce((output, part, index) => {
    const escaped = index < values.length ? escapeValue(values[index]) : ''
    return output + part + escaped
  }, '')
}

export const safeMarkup = escapeHtml`<p>${'<script>'}</p>`
