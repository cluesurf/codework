<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local"
  expand-text="yes">
  <xsl:output method="html" html-version="5" encoding="UTF-8"/>

  <xsl:function name="local:safe-href" as="xs:string">
    <xsl:param name="url" as="xs:string"/>
    <xsl:sequence select="if (matches($url, '^https?://', 'i')) then $url else '#blocked'"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="untrusted" as="xs:string" select="'&lt;script&gt;alert(1)&lt;/script&gt;'"/>
    <xsl:variable name="unsafe-url" as="xs:string" select="'javascript:alert(1)'"/>
    <p>{$untrusted}</p>
    <a href="{local:safe-href($unsafe-url)}">Link</a>
  </xsl:template>
</xsl:stylesheet>
