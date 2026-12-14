<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="pair[xs:integer(@x) eq xs:integer(@y)]" mode="compare" as="xs:string"><xsl:sequence select="'equal'"/></xsl:template>
  <xsl:template match="pair[xs:integer(@x) gt xs:integer(@y)]" mode="compare" as="xs:string"><xsl:sequence select="'greater'"/></xsl:template>
  <xsl:template match="pair[xs:integer(@x) lt xs:integer(@y)]" mode="compare" as="xs:string"><xsl:sequence select="'less'"/></xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="pairs">
      <pair x="3" y="3"/>
      <pair x="5" y="2"/>
      <pair x="1" y="4"/>
    </xsl:variable>
    <xsl:variable name="results" as="xs:string*">
      <xsl:apply-templates select="$pairs/pair" mode="compare"/>
    </xsl:variable>
    <xsl:value-of select="$results" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
