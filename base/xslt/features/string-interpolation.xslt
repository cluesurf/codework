<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:format-status" as="xs:string" expand-text="yes">
    <xsl:param name="name" as="xs:string"/>
    <xsl:param name="unread-count" as="xs:integer"/>
    <xsl:variable name="message" as="xs:string">Hello, {$name} ({$unread-count} unread)</xsl:variable>
    <xsl:sequence select="$message"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:format-status('Ada', 3)"/>
  </xsl:template>
</xsl:stylesheet>
