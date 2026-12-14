<script setup lang="ts">
import { parse as parseJson } from './json_parser'
import { parse as parseToml } from './toml_parser'

const fromJson = parseJson('{"ok":true}')
const fromToml = parseToml('ok = true')
</script>

<template>
  <p>{{ fromJson }} / {{ fromToml }}</p>
</template>
