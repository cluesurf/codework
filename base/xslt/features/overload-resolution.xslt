<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match=".[. instance of xs:integer]" mode="describe" as="xs:string"><xsl:sequence select="'int: ' || ."/></xsl:template>
  <xsl:template match=".[. instance of xs:string]" mode="describe" as="xs:string"><xsl:sequence select="'text: ' || ."/></xsl:template>

  <xsl:function name="local:describe" as="xs:string">
    <xsl:param name="value" as="xs:anyAtomicType"/>
    <xsl:apply-templates select="$value" mode="describe"/>
  </xsl:function>

  <xsl:function name="local:describe" as="xs:string">
    <xsl:param name="first" as="xs:integer"/>
    <xsl:param name="second" as="xs:integer"/>
    <xsl:sequence select="'pair: ' || ($first + $second)"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:describe(42), local:describe('hi'), local:describe(3, 4))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
