<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:array="http://www.w3.org/2005/xpath-functions/array"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs array local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:add" as="xs:integer">
    <xsl:param name="left" as="xs:integer"/>
    <xsl:param name="right" as="xs:integer"/>
    <xsl:sequence select="$left + $right"/>
  </xsl:function>

  <xsl:function name="local:subtract" as="xs:integer">
    <xsl:param name="left" as="xs:integer"/>
    <xsl:param name="right" as="xs:integer"/>
    <xsl:sequence select="$left - $right"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="increment" select="local:add(?, 1)"/>
    <xsl:variable name="difference" select="local:subtract(?, ?)"/>
    <xsl:variable name="mapped" select="array:for-each([1, 2, 3], $increment)"/>
    <xsl:value-of select="(string-join($mapped?* ! string(.), ','), $difference(10, 4))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
