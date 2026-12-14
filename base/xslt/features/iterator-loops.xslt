<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:total-characters" as="xs:integer">
    <xsl:param name="words" as="xs:string*"/>
    <xsl:variable name="lengths" as="xs:integer*">
      <xsl:for-each select="$words">
        <xsl:sequence select="string-length(.)"/>
      </xsl:for-each>
    </xsl:variable>
    <xsl:sequence select="sum($lengths)"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:total-characters(('ant', 'bear', 'cat')), local:total-characters(()))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
