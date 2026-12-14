<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="triple/*[2]" mode="middle" priority="2" as="xs:string">
    <xsl:sequence select="string(.)"/>
  </xsl:template>
  <xsl:template match="triple/*" mode="middle" priority="1"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="samples">
      <triple><a>1</a><b>42</b><c>9</c></triple>
      <triple><first>a</first><second>b</second><third>c</third></triple>
    </xsl:variable>
    <xsl:variable name="middles" as="xs:string*">
      <xsl:apply-templates select="$samples/triple/*" mode="middle"/>
    </xsl:variable>
    <xsl:value-of select="$middles" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
