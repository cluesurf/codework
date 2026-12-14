MATCH (person:Person)
OPTIONAL MATCH (person)-[:HAS_EMAIL]->(contact:Email)
RETURN person.name AS name,
       contact.address AS email
ORDER BY name ASC;
