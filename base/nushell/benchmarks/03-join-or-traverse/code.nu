export def traverse-dependencies-with-machine [
  start_language: string
  machines: table
  language_machines: table
  dependencies: table
]: nothing -> table {
  let assigned = (
    $language_machines
    | where language == $start_language
    | join $machines machine_id
    | first
  )

  mut frontier = [$start_language]
  mut visited = [$start_language]
  mut depth = 0
  mut rows = []

  while ($frontier | is-not-empty) {
    $depth = $depth + 1
    let current_frontier = $frontier
    let current_visited = $visited
    let next_targets = (
      $dependencies
      | where {|edge| ($edge.source_language in $current_frontier) and (not ($edge.target_language in $current_visited)) }
      | get target_language
      | uniq
      | sort
    )

    for target in $next_targets {
      $rows = ($rows | append {
        source_language: $start_language
        host: $assigned.host
        architecture: $assigned.architecture
        target_language: $target
        minimum_depth: $depth
      })
    }

    $visited = ($visited | append $next_targets)
    $frontier = $next_targets
  }

  $rows | sort-by minimum_depth target_language
}
