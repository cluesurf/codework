<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="address" as="xs:string"><xsl:text>Line 1
Line 2</xsl:text></xsl:variable>
    <xsl:variable name="lines" as="xs:string*" select="tokenize($address, '\n')"/>
    <xsl:value-of select="count($lines)"/>
  </xsl:template>
</xsl:stylesheet>
