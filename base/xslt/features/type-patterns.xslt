<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match=".[. instance of xs:integer]" mode="describe" priority="2" as="xs:integer">
    <xsl:sequence select=". * 2"/>
  </xsl:template>
  <xsl:template match=".[. instance of xs:string]" mode="describe" priority="2" as="xs:integer">
    <xsl:sequence select="string-length(.)"/>
  </xsl:template>
  <xsl:template match=".[. instance of item()]" mode="describe" priority="1" as="xs:integer">
    <xsl:sequence select="0"/>
  </xsl:template>

  <xsl:function name="local:describe-any" as="xs:integer">
    <xsl:param name="value" as="item()"/>
    <xsl:apply-templates select="$value" mode="describe"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:describe-any(21), local:describe-any('hello'), local:describe-any(true()))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
