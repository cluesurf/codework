// package.json declares name "hello-demo" and build scripts; run via: npm run build
export const manifest = {
  name: 'hello-demo',
  version: '1.0.0',
  type: 'module',
  scripts: {
    build: 'node index.js',
  },
}

console.log(`${manifest.name}@${manifest.version}`)
