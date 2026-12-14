<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>
  <xsl:mode name="rewrite" on-no-match="shallow-copy"/>

  <xsl:template match="expression/@operator[. eq '+']" mode="rewrite">
    <xsl:attribute name="operator" select="'*'"/>
  </xsl:template>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="form">
      <expression operator="+"><operand>2</operand><operand>3</operand></expression>
    </xsl:variable>
    <xsl:variable name="head" as="xs:string" select="string($form/expression/@operator)"/>
    <xsl:variable name="rewritten">
      <xsl:apply-templates select="$form" mode="rewrite"/>
    </xsl:variable>
    <xsl:variable name="xpath-code" as="xs:string"
      select="$rewritten/expression/operand[1] || ' ' || $rewritten/expression/@operator || ' ' || $rewritten/expression/operand[2]"/>
    <xsl:variable name="evaluated" as="xs:integer">
      <xsl:evaluate xpath="$xpath-code" as="xs:integer"/>
    </xsl:variable>
    <xsl:value-of select="($head, $evaluated)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
