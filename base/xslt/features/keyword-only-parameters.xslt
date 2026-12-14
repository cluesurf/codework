<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- Named template parameters are keyword-only; omitting name on xsl:with-param is XTSE0010. -->
  <xsl:template name="format-price" as="xs:string">
    <xsl:param name="amount" as="xs:decimal" required="yes"/>
    <xsl:param name="currency" as="xs:string" select="'USD'"/>
    <xsl:param name="round-digits" as="xs:integer" select="2"/>
    <xsl:variable name="picture" as="xs:string"
      select="'0.' || string-join((1 to $round-digits) ! '0', '')"/>
    <xsl:sequence select="$currency || ' ' || format-number($amount, $picture)"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="formatted" as="xs:string">
      <xsl:call-template name="format-price">
        <xsl:with-param name="amount" select="19.95"/>
        <xsl:with-param name="currency" select="'EUR'"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:value-of select="$formatted"/>
  </xsl:template>
</xsl:stylesheet>
