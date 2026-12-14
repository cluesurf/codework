<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="department" as="xs:string">
    <xsl:sequence select="'Dept: ' || @name"/>
  </xsl:template>

  <xsl:template match="person" as="xs:string">
    <xsl:sequence select="'Person: ' || text()"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="company">
      <company><department name="Eng"/><person>Ada</person></company>
    </xsl:variable>
    <xsl:variable name="items" as="xs:string*">
      <xsl:apply-templates select="$company/company/*"/>
    </xsl:variable>
    <xsl:value-of select="$items" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
