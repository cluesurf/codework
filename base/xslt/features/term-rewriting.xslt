<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  exclude-result-prefixes="#all">
  <xsl:output method="xml" omit-xml-declaration="yes"/>
  <xsl:mode name="reduce" on-no-match="shallow-copy"/>

  <xsl:template match="add[*[1][self::zero]]" mode="reduce">
    <xsl:apply-templates select="*[2]" mode="reduce"/>
  </xsl:template>

  <xsl:template match="add[*[1][self::s]]" mode="reduce">
    <xsl:variable name="step">
      <add>
        <xsl:copy-of select="*[1]/*"/>
        <xsl:copy-of select="*[2]"/>
      </add>
    </xsl:variable>
    <s><xsl:apply-templates select="$step/add" mode="reduce"/></s>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="term">
      <add><s><s><zero/></s></s><s><zero/></s></add>
    </xsl:variable>
    <xsl:apply-templates select="$term/add" mode="reduce"/>
  </xsl:template>
</xsl:stylesheet>
