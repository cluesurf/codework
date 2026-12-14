<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="apply-tax" as="xs:integer">
    <xsl:param name="price" as="xs:integer" required="yes"/>
    <xsl:param name="current-tax" as="xs:integer" select="5" tunnel="yes"/>
    <xsl:sequence select="$price + $current-tax"/>
  </xsl:template>

  <xsl:template name="checkout" as="xs:integer">
    <xsl:param name="price" as="xs:integer" required="yes"/>
    <xsl:call-template name="apply-tax"><xsl:with-param name="price" select="$price"/></xsl:call-template>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="before" as="xs:integer"><xsl:call-template name="checkout"><xsl:with-param name="price" select="100"/></xsl:call-template></xsl:variable>
    <xsl:variable name="override" as="xs:integer">
      <xsl:call-template name="checkout">
        <xsl:with-param name="price" select="100"/>
        <xsl:with-param name="current-tax" select="12" tunnel="yes"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="after" as="xs:integer"><xsl:call-template name="checkout"><xsl:with-param name="price" select="100"/></xsl:call-template></xsl:variable>
    <xsl:value-of select="($before, $override, $after)" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
