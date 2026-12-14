<#function circleArea radius>
  <#return 3.141592653589793 * radius * radius>
</#function>
area=${circleArea(2.5)?string("0.###############")}
isInf=${(posInfinity!0)?is_infinite?c}
isNaN=${(notANumber!0)?is_nan?c}
