import fs from 'node:fs'
import path from 'node:path'
import { spawnSync } from 'node:child_process'

const [sourcePath, buildDir, artifactPath] = process.argv.slice(2)
if (!sourcePath || !buildDir || !artifactPath) {
  console.error('Usage: build.ts <source> <buildDir> <artifact>')
  process.exit(1)
}

const result = spawnSync(
  'term',
  ['build', '--emit', 'rust', '--compile', '--release', '--output', buildDir, sourcePath],
  { stdio: 'inherit' },
)

if (result.error) {
  console.error(result.error.message)
  process.exit(1)
}
if (result.status !== 0) {
  process.exit(result.status ?? 1)
}

const stem = path.basename(sourcePath, path.extname(sourcePath))
const directBinary = path.join(buildDir, stem)
const cargoBinary = path.join(buildDir, `${stem}-cargo`, 'target', 'release', stem)

let produced: string | null = null
if (fs.existsSync(cargoBinary) && fs.existsSync(directBinary)) {
  produced =
    fs.statSync(cargoBinary).mtimeMs >= fs.statSync(directBinary).mtimeMs
      ? cargoBinary
      : directBinary
} else if (fs.existsSync(cargoBinary)) {
  produced = cargoBinary
} else if (fs.existsSync(directBinary)) {
  produced = directBinary
}

if (!produced) {
  console.error(`Expected compiled Term binary in ${buildDir}`)
  process.exit(1)
}

if (path.resolve(produced) !== path.resolve(artifactPath)) {
  fs.copyFileSync(produced, artifactPath)
  fs.chmodSync(artifactPath, 0o755)
}
