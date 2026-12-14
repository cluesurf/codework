<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="person" mode="summary" as="xs:string">
    <xsl:sequence select="string(@name)"/>
  </xsl:template>

  <xsl:template match="person" mode="detail" as="xs:string">
    <xsl:sequence select="@name || ' (' || @role || ')'"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="input"><person name="Ada" role="Lead"/></xsl:variable>
    <xsl:variable name="summary" as="xs:string"><xsl:apply-templates select="$input/person" mode="summary"/></xsl:variable>
    <xsl:variable name="detail" as="xs:string"><xsl:apply-templates select="$input/person" mode="detail"/></xsl:variable>
    <xsl:value-of select="($summary, $detail)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
