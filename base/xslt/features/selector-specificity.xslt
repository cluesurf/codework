<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="button[@id = 'save']" priority="2" as="xs:string">
    <xsl:sequence select="'green'"/>
  </xsl:template>
  <xsl:template match="button[@class = 'primary']" priority="1" as="xs:string">
    <xsl:sequence select="'blue'"/>
  </xsl:template>
  <xsl:template match="button" as="xs:string">
    <xsl:sequence select="'red'"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="control"><button id="save" class="primary">Save</button></xsl:variable>
    <xsl:variable name="color" as="xs:string"><xsl:apply-templates select="$control/button"/></xsl:variable>
    <xsl:value-of select="$color"/>
  </xsl:template>
</xsl:stylesheet>
