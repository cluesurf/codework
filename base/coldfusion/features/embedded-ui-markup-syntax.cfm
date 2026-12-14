<cffunction name="userBadge" returntype="string">
    <cfargument name="name" type="string" required="true">
    <cfargument name="active" type="boolean" default="true">
    <cfsavecontent variable="markup">
        <cfoutput><div class="badge" data-active="#active#"><span>#encodeForHTML(name)#</span></div></cfoutput>
    </cfsavecontent>
    <cfreturn trim(markup)>
</cffunction>
<cfoutput>#userBadge("Ada", true)#</cfoutput>
