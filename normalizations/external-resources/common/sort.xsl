<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:fn="http://www.w3.org/2005/xpath-functions"
                xmlns:map="http://www.w3.org/2005/xpath-functions/map"
                xmlns:utils="https://share.obvsg.at/xml/xsl/utils"
                xmlns:mrclib="https://share.obvsg.at/xml/xsl/mrclib"
                exclude-result-prefixes="xs utils mrclib"
                expand-text="yes"
                version="3.0">

  <xsl:import href="../../on-save/src/sort.xsl" />
  <xsl:mode name="sort" on-no-match="shallow-copy" />

  <!--
      Sort `363`.
      @_marcFields 363
  -->
  <xsl:template match="datafield[@tag='363']" mode="sort">
    <xsl:call-template name="mrclib:sortSubfieldsToEnd">
        <xsl:with-param name="sortSpec" select="('0', '1', '2', '8', '9')" />
      </xsl:call-template>
  </xsl:template>

  <!--
      Behalte leere Subfelder. Dieses Template überschreibt das importiere Template
      aus `on-save/src/sort.xsl`.
  -->
  <xsl:template match="subfield[not(text())]" mode="sort">
    <xsl:sequence select="." />
  </xsl:template>

 </xsl:stylesheet>
