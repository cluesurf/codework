interface FormatterModule {
  render(value: unknown): string
}

export async function formatValue(kind: 'json' | 'yaml', value: unknown): Promise<string> {
  const specifier = kind === 'json' ? './json.js' : './yaml.js'
  const formatter = (await import(specifier)) as FormatterModule
  return formatter.render(value)
}
