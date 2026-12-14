<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:find-divisor" as="xs:string">
    <xsl:param name="numbers" as="xs:integer*"/>
    <xsl:param name="divisor" as="xs:integer"/>
    <xsl:iterate select="$numbers">
      <xsl:on-completion>
        <xsl:sequence select="'none'"/>
      </xsl:on-completion>
      <xsl:if test=". mod $divisor eq 0">
        <xsl:break select="'found:' || ."/>
      </xsl:if>
    </xsl:iterate>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(
      local:find-divisor((3, 6, 7), 2),
      local:find-divisor((3, 5, 7), 2),
      local:find-divisor((), 2))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
