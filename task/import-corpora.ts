/**
 * Import additional MIT-licensed cross-language code corpora into `deck/codework/code/`:
 *   1. `MdSagorMunshi/hello-world-in-every-language` -> `code/hello-world-run/`
 *      (400 languages with per-language `extension` and `run_command` metadata)
 *   2. `rayyan-anwar/polyglot-code` -> `code/polyglot-code/`
 *      (27 languages solving the same 3 tasks: greeting, Fibonacci(10), Factorial(5))
 *
 * All imported files preserve upstream MIT licenses in `UPSTREAM-LICENSE`.
 */

import { createHash } from 'node:crypto'
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'

const HERE = path.dirname(fileURLToPath(import.meta.url))
const CODEWORK_DIRECTORY = path.resolve(HERE, '..')
const GITHUB_ROOT = process.argv[2] ?? process.env.CORPORA_GITHUB_ROOT

if (!GITHUB_ROOT) {
  console.error('Usage: tsx task/import-corpora.ts <path-to-github-clones-root>')
  console.error('Or set CORPORA_GITHUB_ROOT=/path/to/github.com')
  process.exit(1)
}

function importHelloWorldRun() {
  const sourceDir = path.join(GITHUB_ROOT, 'MdSagorMunshi', 'hello-world-in-every-language')
  const manifestIn = path.join(sourceDir, 'languages.json')
  if (!fs.existsSync(manifestIn)) {
    console.warn(`Skipping hello-world-in-every-language (not found at ${sourceDir})`)
    return
  }

  const targetDir = path.join(CODEWORK_DIRECTORY, 'code', 'hello-world-run')
  fs.mkdirSync(targetDir, { recursive: true })
  const lic = path.join(sourceDir, 'LICENSE')
  if (fs.existsSync(lic)) {
    fs.copyFileSync(lic, path.join(targetDir, 'UPSTREAM-LICENSE'))
  }

  const raw = JSON.parse(fs.readFileSync(manifestIn, 'utf8')) as Array<{
    name: string
    slug: string
    file: string
    extension?: string
    run_command?: string
    category?: string
    notes?: string
  }>

  const entries: Array<Record<string, unknown>> = []
  for (const item of raw) {
    const srcFile = path.join(sourceDir, 'languages', item.slug, item.file)
    if (!fs.existsSync(srcFile) || !fs.statSync(srcFile).isFile()) {
      continue
    }
    const destLangDir = path.join(targetDir, 'languages', item.slug)
    fs.mkdirSync(destLangDir, { recursive: true })
    const destFile = path.join(destLangDir, item.file)
    fs.copyFileSync(srcFile, destFile)

    const buf = fs.readFileSync(srcFile)
    entries.push({
      name: item.name,
      slug: item.slug,
      file_name: item.file,
      relative_path: `languages/${item.slug}/${item.file}`,
      extension: item.extension ? item.extension.toLowerCase() : null,
      run_command: item.run_command ?? null,
      category: item.category ?? null,
      notes: item.notes ?? null,
      byte_length: buf.length,
      content_hash: createHash('sha256').update(buf).digest('hex'),
    })
  }

  fs.writeFileSync(
    path.join(targetDir, 'index.json'),
    `${JSON.stringify(
      {
        source_name: 'MdSagorMunshi/hello-world-in-every-language',
        source_url: 'https://github.com/MdSagorMunshi/hello-world-in-every-language',
        source_license: 'MIT',
        total_count: entries.length,
        entries,
      },
      null,
      2,
    )}\n`,
    'utf8',
  )

  console.log(`Imported ${entries.length} hello-world-run entries with run_command metadata into ${targetDir}`)
}

function importPolyglotCode() {
  const sourceDir = path.join(GITHUB_ROOT, 'rayyan-anwar', 'polyglot-code')
  if (!fs.existsSync(sourceDir)) {
    console.warn(`Skipping polyglot-code (not found at ${sourceDir})`)
    return
  }

  const fileToSlug: Record<string, string> = {
    'main.c': 'c',
    'main.cpp': 'cpp',
    'Program.cs': 'csharp',
    'main.dart': 'dart',
    'main.exs': 'elixir',
    'main.f90': 'fortran',
    'main.go': 'go',
    'main.hs': 'haskell',
    'index.html': 'html',
    'Main.java': 'java',
    'main.js': 'javascript',
    'main.jl': 'julia',
    'main.kt': 'kotlin',
    'main.lua': 'lua',
    'main.m': 'matlab',
    'main.pas': 'pascal',
    'main.pl': 'perl',
    'main.php': 'php',
    'main.py': 'python',
    'main.R': 'r',
    'main.rb': 'ruby',
    'main.rs': 'rust',
    'Main.scala': 'scala',
    'main.sh': 'shell-commands',
    'main.sql': 'sql',
    'main.swift': 'swift',
    'main.ts': 'typescript',
  }

  const targetDir = path.join(CODEWORK_DIRECTORY, 'code', 'polyglot-code')
  fs.mkdirSync(targetDir, { recursive: true })
  const lic = path.join(sourceDir, 'LICENSE')
  if (fs.existsSync(lic)) {
    fs.copyFileSync(lic, path.join(targetDir, 'UPSTREAM-LICENSE'))
  }

  const entries: Array<Record<string, unknown>> = []
  for (const [fileName, langSlug] of Object.entries(fileToSlug)) {
    const srcPath = path.join(sourceDir, fileName)
    if (!fs.existsSync(srcPath) || !fs.statSync(srcPath).isFile()) continue

    const destFolder = path.join(targetDir, 'languages', langSlug)
    fs.mkdirSync(destFolder, { recursive: true })
    const destPath = path.join(destFolder, fileName)
    fs.copyFileSync(srcPath, destPath)

    const buf = fs.readFileSync(srcPath)
    const ext = path.extname(fileName)
    entries.push({
      slug: langSlug,
      file_name: fileName,
      relative_path: `languages/${langSlug}/${fileName}`,
      extension: ext ? ext.toLowerCase() : null,
      byte_length: buf.length,
      content_hash: createHash('sha256').update(buf).digest('hex'),
    })
  }

  fs.writeFileSync(
    path.join(targetDir, 'index.json'),
    `${JSON.stringify(
      {
        source_name: 'rayyan-anwar/polyglot-code',
        source_url: 'https://github.com/rayyan-anwar/polyglot-code',
        source_license: 'MIT',
        tasks: ['greeting', 'fibonacci-10', 'factorial-5'],
        total_count: entries.length,
        entries,
      },
      null,
      2,
    )}\n`,
    'utf8',
  )

  console.log(`Imported ${entries.length} polyglot-code multi-task entries into ${targetDir}`)
}

importHelloWorldRun()
importPolyglotCode()
