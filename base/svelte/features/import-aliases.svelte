<script lang="ts">
  import { parse as parseJson } from './json-parser';
  import { parse as parseToml } from './toml-parser';

  const fromJson = parseJson('{"ok":true}');
  const fromToml = parseToml('ok = true');
</script>

<p>{String(fromJson)} / {String(fromToml)}</p>
