// Analyzed by typescript-language-server (tsserver) with JSX + JSDoc inference.
// Hovering `greet` reports: function greet(name: string): string

/**
 * @param {string} name
 * @returns {string}
 */
export function greet(name) {
  return `Hello, ${name}!`
}

export function Greeting({ name }) {
  return <span>{greet(name)}</span>
}
