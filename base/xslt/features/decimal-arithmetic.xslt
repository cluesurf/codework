<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="exact-sum" as="xs:boolean" select="(0.1 + 0.2) eq 0.3"/>
    <xsl:variable name="subtotal" as="xs:decimal" select="19.99 * 3"/>
    <xsl:value-of select="($exact-sum, $subtotal)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
