<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match=".[. eq 100]" mode="score" as="xs:string"><xsl:sequence select="'perfect'"/></xsl:template>
  <xsl:template match=".[. ge 80 and . le 99]" mode="score" as="xs:string"><xsl:sequence select="'strong'"/></xsl:template>
  <xsl:template match=".[. ge 60 and . le 79]" mode="score" as="xs:string"><xsl:sequence select="'passing'"/></xsl:template>
  <xsl:template match=".[. lt 60]" mode="score" as="xs:string"><xsl:sequence select="'retry'"/></xsl:template>

  <xsl:function name="local:classify-score" as="xs:string">
    <xsl:param name="score" as="xs:integer"/>
    <xsl:apply-templates select="$score" mode="score"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(100, 88, 65, 42) ! local:classify-score(.)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
