<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="salaries">
      <row department="Eng" salary="100"/>
      <row department="Eng" salary="140"/>
      <row department="Ops" salary="90"/>
      <row department="Ops" salary="110"/>
    </xsl:variable>
    <xsl:for-each-group select="$salaries/row" group-by="@department">
      <xsl:variable name="total" as="xs:integer" select="sum(current-group()/@salary ! xs:integer(.))"/>
      <xsl:if test="$total gt 200">
        <xsl:value-of select="current-grouping-key() || ': ' || count(current-group()) || ', ' || $total || '&#10;'"/>
      </xsl:if>
    </xsl:for-each-group>
  </xsl:template>
</xsl:stylesheet>
