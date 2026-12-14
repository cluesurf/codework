grammar SemVer;

version : SEMVER EOF ;

// Matches "1.4.2" and rejects "v1.4"
SEMVER : [0-9]+ '.' [0-9]+ '.' [0-9]+ ;
