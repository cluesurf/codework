<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- XSLT functions are pure and memoizable; xsl:result-document inside one fails with XTDE1480. -->
  <xsl:function name="local:square-sum" as="xs:integer" cache="yes">
    <xsl:param name="left" as="xs:integer"/>
    <xsl:param name="right" as="xs:integer"/>
    <xsl:sequence select="$left * $left + $right * $right"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:square-sum(3, 4)"/>
  </xsl:template>
</xsl:stylesheet>
