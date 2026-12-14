WITH { ada: 95, lin: 88, sam: 91 } AS scores
WITH scores { .*, lin: 92 } AS updatedScores
RETURN updatedScores["lin"] AS linScore;
