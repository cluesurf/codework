<cfscript>
temp = 22;
tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
writeOutput(tier);
</cfscript>
