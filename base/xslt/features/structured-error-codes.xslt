<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:err="http://www.w3.org/2005/xqt-errors"
  exclude-result-prefixes="xs err">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- Binding 'abc' to an xs:integer variable raises W3C error code err:XTTE0570. -->
  <xsl:template name="xsl:initial-template">
    <xsl:variable name="code" as="xs:string">
      <xsl:try select="string(xs:integer('abc'))">
        <xsl:catch select="local-name-from-QName($err:code)"/>
      </xsl:try>
    </xsl:variable>
    <xsl:value-of select="$code"/>
  </xsl:template>
</xsl:stylesheet>
