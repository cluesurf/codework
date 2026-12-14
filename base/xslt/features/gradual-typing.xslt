<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:err="http://www.w3.org/2005/xqt-errors"
  xmlns:local="http://example.com/local" exclude-result-prefixes="xs err local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:load-raw">
    <xsl:param name="flag"/>
    <xsl:sequence select="if ($flag) then 21 else 'bad'"/>
  </xsl:function>

  <xsl:function name="local:double-count" as="xs:integer">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:sequence select="$number * 2"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="ok" select="local:double-count(local:load-raw(true()))"/>
    <xsl:variable name="rejected" as="xs:string">
      <xsl:try select="string(local:double-count(local:load-raw(false())))">
        <xsl:catch errors="err:XTTE0780" select="'contract-error'"/>
      </xsl:try>
    </xsl:variable>
    <xsl:value-of select="($ok, $rejected)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
