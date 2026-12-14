<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match=".[. eq 'Sat'] | .[. eq 'Sun']" mode="weekend" priority="2" as="xs:boolean">
    <xsl:sequence select="true()"/>
  </xsl:template>
  <xsl:template match=".[. instance of xs:string]" mode="weekend" priority="1" as="xs:boolean">
    <xsl:sequence select="false()"/>
  </xsl:template>

  <xsl:function name="local:is-weekend" as="xs:boolean">
    <xsl:param name="day" as="xs:string"/>
    <xsl:apply-templates select="$day" mode="weekend"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="('Sat', 'Sun', 'Mon') ! local:is-weekend(.)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
