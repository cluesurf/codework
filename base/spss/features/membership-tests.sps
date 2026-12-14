DATA LIST FREE / role (A12).
BEGIN DATA
admin
guest
editor
END DATA.
COMPUTE allowed = ANY(role, 'admin', 'editor', 'viewer').
LIST VARIABLES=role allowed.
EXECUTE.
