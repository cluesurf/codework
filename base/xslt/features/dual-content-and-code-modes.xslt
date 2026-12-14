<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs"
  expand-text="yes">
  <xsl:output method="html" html-version="5" indent="yes"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="items" as="xs:string*" select="('Ada', 'Lin')"/>
    <section>
      <h2>Team</h2>
      <ul>
        <xsl:for-each select="$items">
          <li>{.}</li>
        </xsl:for-each>
      </ul>
    </section>
  </xsl:template>
</xsl:stylesheet>
