<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="first" as="xs:string" select="'Ada'"/>
    <xsl:variable name="last" as="xs:string" select="'Lovelace'"/>
    <xsl:variable name="full-name" as="xs:string" select="$first || ' ' || $last"/>
    <xsl:variable name="version" as="xs:string" select="'v' || '2'"/>
    <xsl:value-of select="($full-name, $version)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
