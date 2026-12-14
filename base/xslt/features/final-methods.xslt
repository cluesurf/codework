<?xml version="1.0" encoding="UTF-8"?>
<xsl:package name="http://example.com/token-issuer" package-version="1.0" version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:issuer="http://example.com/token-issuer"
  exclude-result-prefixes="xs issuer">

  <!-- Overriding issuer:algorithm in a using package fails at compile time with XTSE3060. -->
  <xsl:function name="issuer:algorithm" visibility="final" as="xs:string">
    <xsl:sequence select="'SHA-256'"/>
  </xsl:function>

  <!-- Public components remain overridable inside xsl:override in a using package. -->
  <xsl:function name="issuer:label" visibility="public" as="xs:string">
    <xsl:sequence select="'default-issuer'"/>
  </xsl:function>
</xsl:package>
