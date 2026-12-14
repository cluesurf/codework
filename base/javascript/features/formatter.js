// Format with Prettier: npx prettier --write formatter.js (or deno fmt / biome format)
import prettier from 'prettier'

const messySource = 'function   greet(name){return `Hello, ${name}!`}'

export async function formatSnippet(source = messySource) {
  return prettier.format(source, {
    parser: 'babel',
    semi: false,
    singleQuote: true,
  })
}
