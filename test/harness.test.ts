import test from 'node:test'
import assert from 'node:assert/strict'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import { ensureFixtures } from '../task/generate.ts'
import {
  expectedBinaryTrees,
  expectedPrimeSieve,
  validateBinaryTrees,
  validateHelloWorld,
  validatePrimeSieve,
} from '../task/validate.ts'

const rootDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')

test('deterministic fixture generation produces all required inputs', () => {
  const fixtures = ensureFixtures(rootDir)
  assert.equal(fixtures.jobsVerifySpecs.length, 12)
  assert.equal(fixtures.jobsBenchSpecs.length, 24)
})

test('independent validators catch exact and malformed outputs', () => {
  assert.equal(validateHelloWorld('Hello, world!\n').ok, true)
  assert.equal(validateHelloWorld('hello world\n').ok, false)

  const sieve10 = expectedPrimeSieve(10)
  assert.equal(sieve10.count, 4)
  assert.equal(sieve10.lastPrime, 7)
  assert.equal(sieve10.sum, 17n)
  assert.equal(validatePrimeSieve(10, '4 7 17\n').ok, true)
  assert.equal(validatePrimeSieve(10, '4 7 18\n').ok, false)

  const trees6 = expectedBinaryTrees(6)
  assert.equal(validateBinaryTrees(6, trees6).ok, true)
  assert.equal(validateBinaryTrees(6, trees6.replace('127', '128')).ok, false)
})
