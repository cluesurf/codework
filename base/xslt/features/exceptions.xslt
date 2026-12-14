<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:err="http://www.w3.org/2005/xqt-errors"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs err local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:parse-positive" as="xs:integer">
    <xsl:param name="text" as="xs:string"/>
    <xsl:variable name="value" as="xs:integer" select="xs:integer($text)"/>
    <xsl:sequence select="
      if ($value gt 0) then $value
      else error(xs:QName('local:non-positive'), 'Expected a positive integer')"/>
  </xsl:function>

  <xsl:function name="local:safe-positive" as="xs:integer">
    <xsl:param name="text" as="xs:string"/>
    <xsl:try select="local:parse-positive($text)">
      <xsl:catch errors="local:non-positive err:FORG0001" select="0"/>
    </xsl:try>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:safe-positive('12'), local:safe-positive('-4'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
