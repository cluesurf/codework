<#assign winPath = r"C:\users\ada\notes.txt">
<#assign hasBackslash = winPath?contains(r"\")>
path=${winPath}
verbatim=${hasBackslash?c}
