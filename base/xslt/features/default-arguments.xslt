<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="greet" as="xs:string">
    <xsl:param name="name" as="xs:string" required="yes"/>
    <xsl:param name="punctuation" as="xs:string" select="'!'"/>
    <xsl:sequence select="'Hello, ' || $name || $punctuation"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="first" as="xs:string">
      <xsl:call-template name="greet">
        <xsl:with-param name="name" select="'Ada'"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="second" as="xs:string">
      <xsl:call-template name="greet">
        <xsl:with-param name="name" select="'Ada'"/>
        <xsl:with-param name="punctuation" select="'?'"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:value-of select="($first, $second)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
