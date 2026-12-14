<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match=".[. instance of map(*) and ?kind eq 'circle']" mode="area" as="xs:integer">
    <xsl:sequence select="3 * ?radius * ?radius"/>
  </xsl:template>
  <xsl:template match=".[. instance of map(*) and ?kind eq 'square']" mode="area" as="xs:integer">
    <xsl:sequence select="?side * ?side"/>
  </xsl:template>

  <xsl:function name="local:area" as="xs:integer">
    <xsl:param name="shape" as="map(xs:string, item())"/>
    <xsl:apply-templates select="$shape" mode="area"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="circle" select="map { 'kind': 'circle', 'radius': 2 }"/>
    <xsl:variable name="square" select="map { 'kind': 'square', 'side': 5 }"/>
    <xsl:value-of select="(local:area($circle), local:area($square))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
