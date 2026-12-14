export async function formatValue(kind, value) {
  const modulePath = kind === 'json' ? './json.jsx' : './yaml.jsx'
  const formatter = await import(modulePath)
  return formatter.render(value)
}
