<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:format-tag" as="xs:string">
    <xsl:param name="prefix" as="xs:string"/>
    <xsl:param name="text" as="xs:string"/>
    <xsl:sequence select="$prefix || $text"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="info-log" as="function(xs:string) as xs:string"
      select="local:format-tag('[info] ', ?)"/>
    <xsl:value-of select="$info-log('ready')"/>
  </xsl:template>
</xsl:stylesheet>
