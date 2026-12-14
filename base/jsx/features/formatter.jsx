// Format JSX deterministically via Prettier (`prettier --parser babel`) or Biome.
import prettier from 'prettier'

const messySource = 'export function Greet({name}){return <span>{`Hello, ${name}!`}</span>}'

export async function formatSnippet(source = messySource) {
  return prettier.format(source, {
    parser: 'babel',
    semi: false,
    singleQuote: true,
  })
}
