xquery version "3.1";

import module namespace bench = "https://code.surf/benchmark" at "code.xq";
declare option output:method "text";

let $suite :=
  <suite>
    <machines>
      <machine machine_id="m-arm64" host="host-arm64" architecture="aarch64" cpu_count="12" operating_system="macos"/>
      <machine machine_id="m-x64" host="host-x64" architecture="x86_64" cpu_count="16" operating_system="linux"/>
    </machines>
    <language_machines>
      <assignment language="c" machine_id="m-arm64"/>
      <assignment language="rust" machine_id="m-arm64"/>
      <assignment language="term" machine_id="m-arm64"/>
      <assignment language="go" machine_id="m-x64"/>
    </language_machines>
    <dependencies>
      <edge source="term" target="rust"/>
      <edge source="term" target="typescript"/>
      <edge source="rust" target="llvm"/>
      <edge source="typescript" target="node"/>
      <edge source="llvm" target="libc"/>
      <edge source="node" target="libc"/>
      <edge source="c" target="libc"/>
    </dependencies>
  </suite>
let $tab := codepoints-to-string(9)
let $newline := codepoints-to-string(10)
return string-join(
  for $row in bench:traverse-dependencies-with-machine($suite, "term")
  return concat(
    $row/@source_language, $tab,
    $row/@host, $tab,
    $row/@architecture, $tab,
    $row/@target_language, $tab,
    $row/@minimum_depth
  ),
  $newline
) || $newline
