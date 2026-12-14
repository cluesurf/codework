export async function formatValue(kind, value) {
  const specifier = kind === 'json' ? './json.js' : './yaml.js'
  const formatter = await import(specifier)
  return formatter.render(value)
}
