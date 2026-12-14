<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:capitalize" as="xs:string">
    <xsl:param name="word" as="xs:string"/>
    <xsl:sequence select="upper-case(substring($word, 1, 1)) || lower-case(substring($word, 2))"/>
  </xsl:function>

  <xsl:function name="local:normalize-name" as="xs:string">
    <xsl:param name="raw" as="xs:string"/>
    <xsl:sequence select="
      $raw
        => normalize-space()
        => tokenize('\s+')
        => for-each(local:capitalize#1)
        => string-join(' ')"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="' ada lovelace ' => local:normalize-name()"/>
  </xsl:template>
</xsl:stylesheet>
