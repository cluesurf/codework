export interface FormatterModule {
  render(value: number): string;
}

export async function formatValue(kind: "json" | "yaml", value: number): Promise<string> {
  const specifier: string = kind === "json" ? "./json" : "./yaml";
  const formatter: FormatterModule = (await import(specifier)) as FormatterModule;
  return formatter.render(value);
}
