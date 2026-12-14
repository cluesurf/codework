<?xml version="1.0" encoding="UTF-8"?>
<xsl:package name="http://example.com/counter" package-version="1.0" version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:counter="http://example.com/counter"
  exclude-result-prefixes="xs counter">

  <xsl:expose component="function" names="counter:zero#0 counter:increment#1 counter:value#1" visibility="public"/>
  <xsl:expose component="function" names="counter:reset#1" visibility="private"/>

  <xsl:function name="counter:zero" as="xs:integer">
    <xsl:sequence select="0"/>
  </xsl:function>
  <xsl:function name="counter:increment" as="xs:integer">
    <xsl:param name="state" as="xs:integer"/>
    <xsl:sequence select="$state + 1"/>
  </xsl:function>
  <xsl:function name="counter:value" as="xs:integer">
    <xsl:param name="state" as="xs:integer"/>
    <xsl:sequence select="$state"/>
  </xsl:function>
  <xsl:function name="counter:reset" as="xs:integer">
    <xsl:param name="state" as="xs:integer"/>
    <xsl:sequence select="0 * $state"/>
  </xsl:function>
</xsl:package>
