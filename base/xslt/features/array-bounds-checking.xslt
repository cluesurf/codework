<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:array="http://www.w3.org/2005/xpath-functions/array"
  xmlns:err="http://www.w3.org/2005/xqt-errors"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs array err local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:read-at" as="xs:integer">
    <xsl:param name="numbers" as="array(xs:integer)"/>
    <xsl:param name="index" as="xs:integer"/>
    <xsl:sequence select="array:get($numbers, $index + 1)"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="numbers" as="array(xs:integer)" select="[10, 20, 30]"/>
    <xsl:variable name="out-of-bounds" as="xs:string">
      <xsl:try select="string(local:read-at($numbers, 5))">
        <xsl:catch errors="err:FOAY0001" select="'bounds-error'"/>
      </xsl:try>
    </xsl:variable>
    <xsl:value-of select="(local:read-at($numbers, 2), $out-of-bounds)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
