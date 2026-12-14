<#import "csv.ftl" as csv>
<#import "tsv.ftl" as tsv>
<#assign row = ["Ada", "42"]>
${csv.format(row)}
${tsv.format(row)}
