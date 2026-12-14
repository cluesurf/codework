export function escapeHtml(
  parts: TemplateStringsArray,
  ...values: readonly unknown[]
): string {
  return parts.reduce((output, part, index) => {
    if (index >= values.length) {
      return output + part;
    }
    const safeValue = String(values[index])
      .replaceAll("<", "&lt;")
      .replaceAll(">", "&gt;");
    return output + part + safeValue;
  }, "");
}

const untrusted = "<script>";
export const rendered = escapeHtml`<p>${untrusted}</p>`;
console.log(rendered);
