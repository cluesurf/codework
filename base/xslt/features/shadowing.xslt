<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="value" as="xs:string" select="'42'"/>
    <xsl:variable name="value" as="xs:integer" select="xs:integer($value)"/>
    <xsl:variable name="value" as="xs:integer" select="$value * 2"/>
    <xsl:value-of select="$value"/>
  </xsl:template>
</xsl:stylesheet>
