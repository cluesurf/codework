MATCH (source:Language {name: 'term'})-[:RUNS_ON]->(machine:Machine)
MATCH path = (source)-[:DEPENDS_ON*1..10]->(target:Language)
WITH source, machine, target, min(length(path)) AS minimum_depth
RETURN source.name AS source_language,
       machine.host AS host,
       machine.architecture AS architecture,
       target.name AS target_language,
       minimum_depth
ORDER BY minimum_depth ASC, target_language ASC;
