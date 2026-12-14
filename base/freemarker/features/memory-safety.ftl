<#-- Sequences in FreeMarker are immutable values with no raw pointers -->
<#assign nums = [10, 20, 30]>
<#assign total = 0>
<#list nums[0..2] as n>
  <#assign total += n>
</#list>
<#assign updated = nums + [total]>
${total}, ${updated?size}
