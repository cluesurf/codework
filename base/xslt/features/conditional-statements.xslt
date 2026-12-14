<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:record-sign" as="xs:string">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:choose>
      <xsl:when test="$number gt 0">
        <xsl:sequence select="'pos'"/>
      </xsl:when>
      <xsl:when test="$number eq 0">
        <xsl:sequence select="'zero'"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:sequence select="'neg'"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:record-sign(4), local:record-sign(0), local:record-sign(-9))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
