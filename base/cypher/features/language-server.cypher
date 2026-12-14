// Neo4j Cypher Language Server provides hover types and go-to-definition
MATCH (person:Person { name: $name })
WITH person.name AS recipient
WITH "Hello, " + recipient + "!" AS greeting
RETURN greeting;
