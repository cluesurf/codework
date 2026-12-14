<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:err="http://www.w3.org/2005/xqt-errors"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs err local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:parse-or-default" as="xs:integer">
    <xsl:param name="text" as="xs:string"/>
    <xsl:param name="fallback" as="xs:integer"/>
    <xsl:try select="xs:integer($text)">
      <xsl:catch errors="err:FORG0001" select="$fallback"/>
    </xsl:try>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:parse-or-default('42', 0), local:parse-or-default('bad', 0))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
