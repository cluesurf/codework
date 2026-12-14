def traverse_dependencies_with_machine($start_language):
  (.machines | map({key: .machine_id, value: .}) | from_entries) as $machine_index
  | (.language_machines | map({key: .language, value: .machine_id}) | from_entries) as $assignment_index
  | $machine_index[$assignment_index[$start_language]] as $machine
  | .dependencies as $edges
  | {
      frontier: [$start_language],
      visited: {($start_language): 0},
      depth: 0
    }
  | until(
      (.frontier | length) == 0;
      (.depth + 1) as $next_depth
      | .visited as $visited
      | (
          .frontier as $current_frontier
          | $edges
          | map(select(.source_language as $source | $current_frontier | index($source)))
          | map(.target_language)
          | unique
          | map(select($visited[.] == null))
        ) as $next_frontier
      | {
          frontier: $next_frontier,
          visited: ($visited + ($next_frontier | map({key: ., value: $next_depth}) | from_entries)),
          depth: $next_depth
        }
    )
  | .visited
  | to_entries
  | map(select(.key != $start_language))
  | sort_by(.value, .key)
  | map({
      source_language: $start_language,
      host: $machine.host,
      architecture: $machine.architecture,
      target_language: .key,
      minimum_depth: .value
    });
