<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:err="http://www.w3.org/2005/xqt-errors"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs err local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:string-length-or-minus-one" as="xs:integer">
    <xsl:param name="value" as="item()"/>
    <xsl:try select="string-length($value treat as xs:string)">
      <xsl:catch errors="err:XPDY0050" select="-1"/>
    </xsl:try>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:string-length-or-minus-one('hello'), local:string-length-or-minus-one(42))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
