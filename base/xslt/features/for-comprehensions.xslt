<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:even-sum-pairs" as="array(array(xs:integer))">
    <xsl:param name="first" as="xs:integer*"/>
    <xsl:param name="second" as="xs:integer*"/>
    <xsl:sequence select="array {
      for $x in $first, $y in $second
      return if (($x + $y) mod 2 eq 0) then [$x, $y] else ()
    }"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="serialize(local:even-sum-pairs((1, 2, 3), (10, 20)), map { 'method': 'json' })"/>
  </xsl:template>
</xsl:stylesheet>
