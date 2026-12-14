<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:circle-area" as="xs:double">
    <xsl:param name="radius" as="xs:double"/>
    <xsl:sequence select="3.141592653589793e0 * $radius * $radius"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="infinity" as="xs:double" select="1.0e0 div 0.0e0"/>
    <xsl:variable name="not-a-number" as="xs:double" select="0.0e0 div 0.0e0"/>
    <xsl:value-of select="(local:circle-area(2.5e0), $infinity, not($not-a-number eq $not-a-number))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
