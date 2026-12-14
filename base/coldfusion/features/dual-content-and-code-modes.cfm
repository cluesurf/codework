<cfset items = ["Ada", "Lin"]>
<h2>Members</h2>
<ul>
<cfloop array="#items#" item="person">
    <cfoutput><li>#person#</li></cfoutput>
</cfloop>
</ul>
