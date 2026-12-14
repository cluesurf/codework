<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="connect" as="xs:string">
    <xsl:param name="host" as="xs:string" required="yes"/>
    <xsl:param name="port" as="xs:integer" required="yes"/>
    <xsl:param name="tls" as="xs:boolean" required="yes"/>
    <xsl:sequence select="(if ($tls) then 'https://' else 'http://') || $host || ':' || $port"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="url" as="xs:string">
      <xsl:call-template name="connect">
        <xsl:with-param name="tls" select="true()"/>
        <xsl:with-param name="port" select="443"/>
        <xsl:with-param name="host" select="'example.com'"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:value-of select="$url"/>
  </xsl:template>
</xsl:stylesheet>
