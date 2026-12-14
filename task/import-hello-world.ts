/**
 * Import the MIT-licensed `leachim6/hello-world` collection into
 * `deck/codework/code/hello-world/` and build a deterministic `index.json`
 * manifest (name, slug, file, extension, size, sha256) for `deck/codework`
 * and `code.surf` database seeding.
 *
 * Source: https://github.com/leachim6/hello-world
 * License: MIT (Copyright (c) 2018 - 2022 Mike Donaghy [leachim6])
 */

import { createHash } from 'node:crypto'
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const HERE = path.dirname(fileURLToPath(import.meta.url))
const CODEWORK_DIRECTORY = path.resolve(HERE, '..')
const TARGET_DIRECTORY = path.join(CODEWORK_DIRECTORY, 'code', 'hello-world')

const BUCKET_DIRS = [
  '#',
  'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
  'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z',
]

export interface HelloWorldManifestEntry {
  name: string
  slug: string
  bucket: string
  file_name: string
  relative_path: string
  extension: string | null
  byte_length: number
  is_utf8_text: boolean
  content_hash: string
}

function slugifyLanguageName(raw: string): string {
  const cleaned = raw
    .replace(/\+\+/g, '-plus-plus')
    .replace(/\+/g, '-plus')
    .replace(/#/g, '-sharp')
    .replace(/\*/g, '-star')
    .replace(/&/g, '-and-')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .replace(/-{2,}/g, '-')

  if (cleaned.length > 0) {
    return cleaned
  }
  const hash = createHash('sha256').update(raw).digest('hex').slice(0, 8)
  return `lang-${hash}`
}

function isProbablyUtf8Text(buf: Buffer): boolean {
  if (buf.length === 0) return false
  // Reject files with NUL bytes (binary images, archives, etc.)
  for (let i = 0; i < Math.min(buf.length, 4096); i++) {
    if (buf[i] === 0) return false
  }
  return true
}

function main() {
  const sourceDirectory = process.argv[2] ?? process.env.HELLO_WORLD_SOURCE
  if (!sourceDirectory) {
    console.error('Usage: tsx task/import-hello-world.ts <path-to-leachim6-hello-world-clone>')
    console.error('Or set HELLO_WORLD_SOURCE=/path/to/hello-world')
    process.exit(1)
  }
  if (!fs.existsSync(sourceDirectory)) {
    console.error(`Source repository not found: ${sourceDirectory}`)
    process.exit(1)
  }

  fs.mkdirSync(TARGET_DIRECTORY, { recursive: true })

  // Copy upstream LICENSE for attribution compliance
  const upstreamLicense = fs.existsSync(path.join(sourceDirectory, 'license'))
    ? path.join(sourceDirectory, 'license')
    : path.join(sourceDirectory, 'LICENSE')
  if (fs.existsSync(upstreamLicense)) {
    fs.copyFileSync(upstreamLicense, path.join(TARGET_DIRECTORY, 'UPSTREAM-LICENSE'))
  }

  const entries: HelloWorldManifestEntry[] = []
  const usedSlugs = new Map<string, number>()

  for (const bucket of BUCKET_DIRS) {
    const srcBucket = path.join(sourceDirectory, bucket)
    if (!fs.existsSync(srcBucket) || !fs.statSync(srcBucket).isDirectory()) {
      continue
    }
    const destBucket = path.join(TARGET_DIRECTORY, bucket)
    fs.mkdirSync(destBucket, { recursive: true })

    const files = fs.readdirSync(srcBucket).sort((a, b) => a.localeCompare(b))
    for (const fileName of files) {
      const srcFile = path.join(srcBucket, fileName)
      const stat = fs.statSync(srcFile)
      if (!stat.isFile()) continue

      const destFile = path.join(destBucket, fileName)
      fs.copyFileSync(srcFile, destFile)

      const buf = fs.readFileSync(srcFile)
      const ext = path.extname(fileName)
      const baseName = ext && fileName.length > ext.length ? fileName.slice(0, -ext.length) : fileName
      const baseSlug = slugifyLanguageName(baseName)
      const seenCount = usedSlugs.get(baseSlug) ?? 0
      usedSlugs.set(baseSlug, seenCount + 1)
      const slug = seenCount === 0 ? baseSlug : `${baseSlug}-${seenCount + 1}`

      entries.push({
        name: baseName,
        slug,
        bucket,
        file_name: fileName,
        relative_path: `${bucket}/${fileName}`,
        extension: ext ? ext.toLowerCase() : null,
        byte_length: buf.length,
        is_utf8_text: isProbablyUtf8Text(buf),
        content_hash: createHash('sha256').update(buf).digest('hex'),
      })
    }
  }

  const manifest = {
    source_name: 'leachim6/hello-world',
    source_url: 'https://github.com/leachim6/hello-world',
    source_license: 'MIT',
    attribution: 'Copyright (c) 2018 - 2022 Mike Donaghy [leachim6] and contributors',
    total_count: entries.length,
    text_count: entries.filter(e => e.is_utf8_text).length,
    binary_count: entries.filter(e => !e.is_utf8_text).length,
    entries,
  }

  fs.writeFileSync(
    path.join(TARGET_DIRECTORY, 'index.json'),
    `${JSON.stringify(manifest, null, 2)}\n`,
    'utf8',
  )

  console.log(
    `Imported ${manifest.total_count} Hello World programs (${manifest.text_count} UTF-8 text, ${manifest.binary_count} binary) into ${TARGET_DIRECTORY}`,
  )
}

main()
