<cfset employees = queryNew("name,department,salary", "varchar,varchar,integer", [
    ["Ada", "Eng", 140],
    ["Ben", "Ops", 95],
    ["Cam", "Eng", 110]
])>
<cfquery name="eng" dbtype="query">
    SELECT name
    FROM employees
    WHERE department = 'Eng'
    ORDER BY salary DESC
</cfquery>
<cfoutput>#valueList(eng.name)#</cfoutput>
