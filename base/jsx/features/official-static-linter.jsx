// Lint JSX with ESLint (`no-unused-vars`, `eqeqeq`) or Biome.
import { Linter } from 'eslint'

const sample = `
export function check(flag) {
  const temp = 5
  return flag == true
}
`

export function runOfficialLinter(source = sample) {
  const linter = new Linter()
  return linter.verify(source, {
    languageOptions: { ecmaVersion: 2024, parserOptions: { ecmaFeatures: { jsx: true } } },
    rules: { 'no-unused-vars': 'warn', eqeqeq: 'warn' },
  })
}
